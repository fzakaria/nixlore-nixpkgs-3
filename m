From: "atrzaska" <atrzaska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem: 2.6.8 -> 2.6.10
Date: Wed, 15 Mar 2017 22:02:02 +0000
Message-ID: <23902.c286893674@nixpkgs.nixlore.dev>
In-Reply-To: <23902@nixpkgs.nixlore.dev>
References: <23902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23902#issuecomment-286893674
X-GitHub-Login: atrzaska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@VictorJava I think it works fine. I can install new rails app easily and all gems are installed.

```
➜  myapp rm -rf gems  
➜  myapp nix-shell --pure

[nix-shell:~/Documents/myapp]$ bundle install --path gems
Fetching gem metadata from https://rubygems.org/.......
Fetching version metadata from https://rubygems.org/..
Fetching dependency metadata from https://rubygems.org/.
Installing rake 12.0.0
Installing abstract_type 0.0.7
Installing concurrent-ruby 1.0.5
Installing i18n 0.8.1
Installing minitest 5.10.1
Installing thread_safe 0.3.6
Installing builder 3.2.3
Installing erubis 2.7.0
Installing mini_portile2 2.1.0
Installing rack 2.0.1
Installing nio4r 2.0.0 with native extensions
Installing websocket-extensions 0.1.2
Installing mime-types-data 3.2016.0521
Installing arel 7.1.4
Installing ice_nine 0.11.2
Installing public_suffix 2.0.5
Installing arrayfields 4.9.2
Installing ast 2.3.0
Installing parallel 1.11.1
Installing chronic 0.10.2
Installing hirb 0.7.3
Installing json_pure 2.0.3
Installing fattr 2.3.0
Installing map 6.6.0
Installing unf_ext 0.0.7.2 with native extensions
Installing netrc 0.11.0
Installing sexp_processor 4.8.0
Installing code_metrics 0.1.3
Installing coderay 1.1.1
Installing equalizer 0.0.11
Installing diff-lcs 1.2.5
Installing path_expander 1.0.1
Installing json 2.0.3 with native extensions
Installing method_source 0.8.2
Installing metric_fu-Saikuro 1.1.3
Installing multi_json 1.12.1
Installing require_all 1.4.0
Installing ruby-progressbar 1.8.1
Installing redcard 1.1.0
Installing rainbow 2.2.1 with native extensions
Installing procto 0.0.3
Installing puma 3.8.2 with native extensions
Using bundler 1.14.6
Installing thor 0.19.4
Installing sqlite3 1.3.13 with native extensions
Installing tzinfo 1.2.2
Installing memoizable 0.4.2
Installing nokogiri 1.7.0.1 with native extensions
Installing rack-test 0.6.3
Installing sprockets 3.7.1
Installing websocket-driver 0.6.5 with native extensions
Installing mime-types 3.1
Installing addressable 2.5.0
Installing parser 2.3.3.1
Installing cane 2.6.2
Installing main 6.2.2
Installing unf 0.1.4
Installing ruby_parser 3.8.4
Installing code_analyzer 0.4.7
Installing activesupport 5.0.2
Installing adamantium 0.2.0
Installing loofah 2.0.3
Installing mail 2.6.4
Installing launchy 2.4.3
Installing domain_name 0.5.20170223
Installing flay 2.8.1
Installing flog 4.6.1
Installing roodi 3.3.1
Installing rails-dom-testing 2.0.2
Installing globalid 0.3.7
Installing activemodel 5.0.2
Installing rails_best_practices 1.18.0
Installing concord 0.1.5
Installing rails-html-sanitizer 1.0.3
Installing http-cookie 1.0.3
Installing activejob 5.0.2
Installing activerecord 5.0.2
Installing unparser 0.2.5
Installing actionview 5.0.2
Installing rest-client 2.0.1
Installing reek 2.2.1
Installing actionpack 5.0.2
Installing churn 0.0.35
Installing actioncable 5.0.2
Installing actionmailer 5.0.2
Installing railties 5.0.2
Installing sprockets-rails 3.2.0
Installing metric_fu 4.12.0
Installing rails 5.0.2
Bundle complete! 4 Gemfile dependencies, 89 gems now installed.
Bundled gems are installed into ./gems.
Post-install message from rails_best_practices:
********************************************************************************

  rails_best_practices is a code metric tool to check the quality of rails codes.

  I highly recommend you browse the Rails Best Practices website first.

      http://rails-bestpractices.com

  Please also try our online service

      http://railsbp.com

  Enjoy!

      Richard Huang (flyerhzm@gmail.com)

********************************************************************************

[nix-shell:~/Documents/myapp]$ gem -v
2.6.10

[nix-shell:~/Documents/myapp]$ bundle exec rails s -b 0.0.0.0
=> Booting Puma
=> Rails 5.0.2 application starting in development on http://0.0.0.0:3000
=> Run `rails server -h` for more startup options
Puma starting in single mode...
* Version 3.8.2 (ruby 2.3.3-p222), codename: Sassy Salamander
* Min threads: 5, max threads: 5
* Environment: development
* Listening on tcp://0.0.0.0:3000
Use Ctrl-C to stop
```

Gemfile:
```
source 'https://rubygems.org'

gem 'metric_fu', '4.12.0'
gem 'puma', '~> 3.0'
gem 'rails', '~> 5.0.2'
gem 'sqlite3'
```

shell.nix:
```
let
  commit = "376d960034d90c33b9a59db168151b18ccb8bdc5";
  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/archive/${commit}.tar.gz";
in with import nixpkgs {};

stdenv.mkDerivation rec {
  name = "myapp";
  buildInputs = [
    bashInteractive
    bundler
    ruby
    imagemagick
    sqlite
  ];
}
```
