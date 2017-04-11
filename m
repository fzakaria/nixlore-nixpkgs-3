From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Setup.hs isn't only compiled with setup-depends
Date: Tue, 11 Apr 2017 13:03:49 +0000
Message-ID: <24809.c293254019@nixpkgs.nixlore.dev>
In-Reply-To: <24809@nixpkgs.nixlore.dev>
References: <24809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24809#issuecomment-293254019
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a Nix issue. The Cabal documentation isn't clear here:

https://www.haskell.org/cabal/users-guide/developing-packages.html#custom-setup-scripts

But looking at the Cabal code, you'll find some useful documentation:

https://github.com/haskell/cabal/blob/20de0bfea72145ba1c37e3f500cee5258cc18e51/cabal-install/Distribution/Client/Configure.hs#L252-L256

Notice that Nix uses all dependencies:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/generic-builder.nix#L148-L154

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/generic-builder.nix#L214-L220

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/generic-builder.nix#L134
