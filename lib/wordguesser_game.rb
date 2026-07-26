class WordGuesserGame
  # add the necessary class methods, attributes, etc. here
  # to make the tests in spec/wordguesser_game_spec.rb pass.
  attr_accessor :word, :guesses, :wrong_guesses

  # Get a word from remote "random word" service
  def initialize(word)
    @word = word
    @guesses = ''
    @wrong_guesses = ''
  end

  def guess(letter)
    raise ArgumentError if letter.nil? || letter.empty? ||letter =~ /[^a-zA-Z]/
    letter = letter.downcase

    # if the letter has guessed, return false no matter what 
    if @guesses.include?(letter) ||@wrong_guesses.include?(letter)
      return false
    end 

    # verify if it's a correct guess 
    if @word.downcase.include?(letter)
      @guesses << letter
    else
      @wrong_guesses << letter
    end
    true
  end 
  
  # get masked string like "-a-a-a"
  def word_with_guesses
    result = ''
    @word.each_char do |char|
      if @guesses.include?(char.downcase)
        result << char 
      else 
        result << '-'
      end 
    end 
    result 
  end 

  # current status: win or lose or play? 
  def check_win_or_lose
    if@wrong_guesses.length >= 7 
      :lose
    elsif !word_with_guesses.include?('-')
      :win 
    else 
      :play 
    end 
  end 

  # # part 1 done 







  # You can test it by installing irb via $ gem install irb
  # and then running $ irb -I. -r app.rb
  # And then in the irb: irb(main):001:0> WordGuesserGame.get_random_word
  #  => "cooking"   <-- some random word
  def self.get_random_word
    require 'uri'
    require 'net/http'
    uri = URI('https://randomword.saasbook.info/RandomWord')
    Net::HTTP.start(uri.host, uri.port, use_ssl: true) do |http|
      response = http.get(uri.path)
      return response.body.scan(/<div>(.+?)<\/div>/).flatten.first
    end
  end
end
