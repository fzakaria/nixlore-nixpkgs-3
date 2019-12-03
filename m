From: "waiting-for-dev" <waiting-for-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby on Rails on NixOS
Date: Tue, 03 Dec 2019 16:35:51 +0000
Message-ID: <45980.c561249609@nixpkgs.nixlore.dev>
In-Reply-To: <45980@nixpkgs.nixlore.dev>
References: <45980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45980#issuecomment-561249609
X-GitHub-Login: waiting-for-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just be careful with given rails command:
```sh
bundle exec rails new . --force --skip-bundle
```
It will fail while attempting `rails webpacker:install` automatically.

A better workflow is executing:
```sh
bundle exec rails new . --force --skip-bundle --skip-webpack-install
```
Then, after last `bundix -l`, run `rails webpacker:install` yourself.

Another problem is if you don't have `yarn` installed or you execute with `nix-shell --pure`. It is safer and more self-contained if you add yarn to your `nix.shell`:
```nix
  with import <nixpkgs> {};                                                                                                      
                                                                                                                                 
  let                                                                                                                            
    env = bundlerEnv {                                                                                                           
      name = "rails_app";                                                                                                        
      gemdir = ./.;                                                                                                              
    };                                                                                                                           
  in                                                                                                                             
    stdenv.mkDerivation {                                                                                                        
      name = "rails_app";                                                                                                        
      buildInputs = [env yarn];                                                                                                  
    }
```
