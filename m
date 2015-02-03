From: "miguel-negrao" <miguel-negrao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod --help doesn't work
Date: Tue, 03 Feb 2015 11:05:09 +0000
Message-ID: <6104.c72632430@nixpkgs.nixlore.dev>
In-Reply-To: <6104@nixpkgs.nixlore.dev>
References: <6104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6104#issuecomment-72632430
X-GitHub-Login: miguel-negrao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it seems ghc-mod is now installing from the unstable channel.

I think it will take me a while to figure out how to use the haskellngPackages.  I've mostly been using nix to setup an environment for each project by having a default.nix like below and doing nix-shell and then working with emacs, ghc-mod and ghc.
```
{ haskellPackages ? (import <nixpkgs> {}).haskellPackages }:

haskellPackages.cabal.mkDerivation (self: {
  pname = "blah";
  version = "0.1.0";
  src = ./.;
  buildDepends =  with haskellPackages; [scotty acidState blazeHtml JuicyPixels Rasterific];
  buildTools =  with haskellPackages; [ cabalInstall ghcMod ];
  enableSplitObjs = false;
})
```
How would I migrate such a default.nix to haskellngPackages ?
