From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal2nix: split into a lightweight version and a wrapper
Date: Fri, 28 Feb 2020 14:20:36 +0000
Message-ID: <81125.c592533580@nixpkgs.nixlore.dev>
In-Reply-To: <81125@nixpkgs.nixlore.dev>
References: <81125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81125#issuecomment-592533580
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Thanks for the review! Regarding your points:
- I agree that it was a bit rash to change the ghc along with this change. But I also agree that aligning it to the default version of `haskell-updates` is probably for the best.
- I feel too that it's weird to have `cabal2nix-unwrapped` living at the top-level, but I dont really know where else to put it (apart from inlining it both in `cabal2nix` and in `haskellSrc2nix`, which doesn't sound great). Maybe it can be available as `cabal2nix.unwrapped`, but that might make overriding much harder. Do you have a suggestion?
  EDIT: `grep '\-unwrapped'  pkgs/top-level/all-packages.nix |wc -l` (58) suggest that it's an existing pattern to expose the unwrapped version at the top level.
- For `symlinkJoin`, I followed https://nixos.wiki/wiki/Nix_Cookbook#Wrapping_packages, but it shouldn't be hard to rewrite it as a plain `mkDerivation`. I'll do that now.
