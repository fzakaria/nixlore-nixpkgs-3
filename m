From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpgme-1.11.1 - does not provide gpgme.h header file
Date: Tue, 08 May 2018 01:37:16 +0000
Message-ID: <40039.c387257310@nixpkgs.nixlore.dev>
In-Reply-To: <40039@nixpkgs.nixlore.dev>
References: <40039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40039#issuecomment-387257310
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome!

> However, if I use stdenv.mkDerivation in place of haskell.lib.buildStackProject or if I work outside of a nix-shell, installing gpgme and libgpg-error with nix-env -i, my haskell project does not compile and results in the same error that I initially posted. Is this to be expected? If so, can you please explain why?

So when you run ```nix-env -i``` it will symlink things into ```$HOME/.nix-profile```. By default, Nix will set some variables like PATH & MANPATH to pick up things in $HOME/.nix-profile, but we don't intend to set up too much besides these "standard" variables. Instead, we prefer to do things inside ```nix-shell``` (which I think is also what ```stack --nix``` uses) that are closer to how Nixpkgs are built.

Here is maybe what you wanted to do originally (which still works but gets ugly with lots of dependencies):
```
stack build --extra-lib-dirs=$(nix-build '<nixpkgs>' -A gpgme.out)/lib --extra-include-dirs=$(nix-build '<nixpkgs>' -A gpgme.dev)
```
Hopefully we can fix the issue with propagation though.
