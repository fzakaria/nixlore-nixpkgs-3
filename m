From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [meta] The perfect ruby development platforms
Date: Tue, 15 Mar 2016 21:45:17 +0000
Message-ID: <13945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13945
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a collection of notes that describe some of the current issues and possible improvement that could happen when doing ruby development with nix. I will update the description as I get feedback and once there is a clear idea of the path to follow I will split it into different issues and close this ticket.
## Current setup
- direnv to manage per-project environment
- each ruby project has an .envrc that looks a bit like:
``` bash
# This imports a couple of things from the nix-shell
# nokogiri always needs zlib and some times libiconv to install
# the ruby version varies as needed
use nix -p ruby_2_2 zlib libiconv mysql.lib
# this setups a GEM_HOME inside of $PWD/.direnv/ruby
layout ruby
```
- I need to `gem install bundler` in each project because `nixos.bundler` is tied to a specific ruby version
## Development issues

Bundix is perfect to derive a nix expressions from a Gemfile.lock during packaging but not super useful during development right now.

`bundle update` is a mechanism to find new gems based on the Gemfile, the rubygems index and a constraint solver on the published versions. Unfortunately it is not able to update the Gemfile.lock without installing the gems, so I end up installing the gems locally anyways (because changing the set of dependencies is quite a regular operation).

Bundler doesn't use nix to build packages so I don't benefit from the cache between projects (especially nokogiri). I also have to inject all the build dependencies manually instead of benefiting from the defaultGemConfig.

Maintaining a gemset.nix along-side the Gemfile.lock just adds more churn to the repo and it not always welcome when other people aren't using nix.
## Packaging issues

Ruby projects often have private git repos listed as dependencies. Right now the only way for nix to find these is if they are pre-loaded in the store with nix-prefetch-git (because of sandboxing, nix-daemon doesn't have access to the SSH_AUTH_SOCK). It's possible to use `bundix` to do that but I am not sure how to just to the pre-fetching step. Also, hydra..

Gemfile often have local paths are dependencies, either with the `gemspec` declaration or some time by pointing to sub-directories. bundlerEnv and bundix don't handle that at the moment. I think it could be fixed by copying ./. into the same derivation as the Gemfile and Gemfile.lock so not too hard to fix.

`cide` is a standalone ruby program but when I use it in other ruby projects the `GEM_HOME` environment variables seem to affect the behaviour of it. I also had to wrap the bundlerEnv in a standard mkDerivation because it was exposing other programs in the bin/ folder like "bundler". There must be a better way to create a derivation from a program and only expose it's binaries.

Rubygems is very well ingrained with ruby nowadays but I can't keep thinking that ruby packaging could be made much more lite-weight if the nix hook would just expand the ruby $LOAD_PATH with all the dependencies instead.

nitpick but it would be nice to convert the NIX_POST_EXTRACT_FILES_HOOK to a standard postUnpack hook.

A lot of other programming languages have a `pkgs/development/<lang>-modules` folder and a package set in pkgs/top-level/<lang>-packages.nix. For now I can only think of bundix and bundler to be useful in that set since we tend to manage project dependencies with the Gemfile.lock instead. Should we use that space for the gemconfig.nix instead ?
## Gimpse into the ideal ruby development
- `use nix -p ruby_2_2.dev` for the `.envrc` automatically loads the right ruby and bundler (or even better derived from the Gemfile `ruby "2.2.3"` directive or a `.ruby-version` file)
- `bundle install` and `bundle update` would use nix to build each gem as a derivation, and infer the dependencies based on the gemConfig

I think the way forward is to have some sort of integration between bundler and nix. It's going to be hard given how complex bundler already is.

I would also like to propose a way for the nix sandbox to import a user's SSH_AUTH_SOCK for seamless building of ssh dependencies. After all, it doesn't matter to the result how the derivation was fetched.
## Split tickets
- #13601 implements the ruby.dev idea
- #14027 implements moving the dev packages to ruby-modules

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13945
