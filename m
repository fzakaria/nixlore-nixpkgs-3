From: "VictorJava" <VictorJava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem: 2.6.8 -> 2.6.10
Date: Thu, 16 Mar 2017 08:43:45 +0000
Message-ID: <23902.c286992147@nixpkgs.nixlore.dev>
In-Reply-To: <23902@nixpkgs.nixlore.dev>
References: <23902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23902#issuecomment-286992147
X-GitHub-Login: VictorJava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still cannot get what is wrong with all this.

I firstly install gems rainbow and rake explicitly. Then I run bundle install and there is error that rake cannot be found and also that rainbow failed to build.

    An error occurred while installing rainbow (2.2.1), and Bundler cannot continue.
    Make sure that `gem install rainbow -v '2.2.1'` succeeds before bundling.

Whole stacktrace including ruby and gem version check:
https://gist.github.com/VictorJava/f2c97a679036d0aec39d1dade561ae1e
(Script is executed by Jenkins slave with ubuntu 16.04).

My Gemfile:

    source "https://rubygems.org"
    gem 'fastlane'
    plugins_path = File.join(File.dirname(__FILE__), 'fastlane', 'Pluginfile')
    eval(File.read(plugins_path), binding) if File.exist?(plugins_path)

Command are being executed:

    gem install rake
    gem install rainbow -v '2.2.1'
    gem install rake
    bundle install
    gem install rake
    bundle exec fastlane install_plugins

(installed explicitly rake several times just to be sure).
