From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby on Rails on NixOS
Date: Tue, 11 Sep 2018 11:13:29 +0000
Message-ID: <45980.c420237306@nixpkgs.nixlore.dev>
In-Reply-To: <45980@nixpkgs.nixlore.dev>
References: <45980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45980#issuecomment-420237306
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working on an existing Rails app is quite straightforward (run `bundix`, and then make a trivial shell.nix that uses `bundlerEnv` as documented in the manual). However, generating a new one presents a bit of a bootstrapping problem, because how do you get the `rails` executable in the first place. The trick is to set up a nix-shell environment for a Gemfile containing just Rails, and then use that to generate the application:
```sh
$ mkdir rails_app
$ cd rails_app
$ cat > Gemfile
source "https://rubygems.org"
gem "rails"
$ nix-shell -p bundix --run 'bundix -l'
$ cat > shell.nix
with import <nixpkgs> {};

(bundlerEnv {
  name = "rails_app";
  gemdir = ./.;
}).env
$ nix-shell --run 'bundle exec rails new . --force --skip-bundle'
$ nix-shell -p bundix --run 'bundix -l'
```
At this point, running `nix-shell` should give you a Nix shell with all the dependencies of your Rails application available, and eg `bundle exec rails server` should work.
