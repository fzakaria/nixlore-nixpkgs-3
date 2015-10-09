From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS LTS package sets
Date: Fri, 09 Oct 2015 03:13:00 +0000
Message-ID: <10215.c146744716@nixpkgs.nixlore.dev>
In-Reply-To: <10215@nixpkgs.nixlore.dev>
References: <10215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10215#issuecomment-146744716
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@k0001 Sorry, but what exactly about ghcjs getting a ~~haskell~~ hackage release is relevant? Not sure I saw anything of note here, https://github.com/ghcjs/ghcjs/wiki/Hackage-release-checklist but maybe I am missing something, or it has to do with the release process itself. You've mentioned that we are stuck until next release, and I trust you have a good reason for that, but what is it? :)

edit: If I had to guess, it seems like ghcjs-boot should just be done away with altogether, and something like a stack constraints file be used instead. For the things that are coppied from the GHC source tree, well, there has to be a better way. Maybe the new ghc build system will help.

@mayhewluke Actually the package sets are already defined to be compiler agnostic, check out `pkgs/development/haskell-modules/configuration-lts-3.6.nix`. It's just that currently they are only exposed applied to ghc, hence the big long `<...>` in bennof's script to find the original file. Just exposing the originals to avoid the `<...>` would I suppose to be a step in the right direction. Conversely, a derivation by definition has all dependencies resolves exactly--it's an exact plan for building something.
