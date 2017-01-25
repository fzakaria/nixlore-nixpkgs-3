From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bundler installs gems using the wrong ruby
Date: Wed, 25 Jan 2017 11:29:15 +0000
Message-ID: <22127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22127
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Bundler installs gems into the wrong directory as it uses the ruby on which it depends and ignores what you have chosen

Cc: @zimbatm @cstrahan 

### Steps to reproduce

1. Install ruby_2_4 into the system environment
2. Create a test directory ```mktemp -d``` and put the following files in:

Gemfile:
```ruby
source 'https://rubygems.org'
gem 'rake'
```
.envrc:
```sh
use nix -p bundler
layout ruby
```
3. Now ```direnv allow``` and ```bundle install --path $GEM_HOME```.

The problem is, that bundler has a dependency on ruby 2.3.3 (as of today) and so will install the gem into ```.direnv/ruby/ruby/2.3.3``` and not ```.direnv/ruby/ruby/2.4.0``` which means that trying to run ```rake -T```, you will get an error like "Your bundle is locked to rake (12.0.0), but that version could not be found..."

Running ```bundle exec rake -T``` works, because ruby 2.3.3 is used.

## Technical details

* NixOS: 17.03.git.c33f79c16aM (Gorilla)
* Nix: nix-env (Nix) 1.11.5
* nixpkgs: 17.03.git.c33f79c16aM

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22127
