From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix haskellPackages.fltkhs
Date: Tue, 20 Nov 2018 17:48:20 +0000
Message-ID: <50828.c440368479@nixpkgs.nixlore.dev>
In-Reply-To: <50828@nixpkgs.nixlore.dev>
References: <50828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50828#issuecomment-440368479
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The cabal2nix PR should take care of `appendConfigureFlag "-fopengl"` and `addExtraLibrary super.OpenGLRaw` (which I'm hoping now ends up implied by the flag.

OK. I've re-generated the hackage package set in `haskell-updates` branch @ 8272d0638f9d157ff721a59c573be76d3094adec with the new version.

> 
> What about `addPkgconfigDepend pkgs.libGLU_combined` and `addSetupDepend pkgs.fltk14`, do those go somewhere in cabal2nix as well?

There are two places that might be relevant: the post-process hooks at https://github.com/NixOS/cabal2nix/blob/master/src/Distribution/Nixpkgs/Haskell/FromCabal/PostProcess.hs#L72 allow you to modify the generated Nix expression as you see fit, i.e. to fix up insufficient Cabal files.

Then there is the "name lookup" code in https://github.com/NixOS/cabal2nix/blob/master/src/Distribution/Nixpkgs/Haskell/FromCabal/Name.hs which you can extend to make sure cabal2nix maps system library names used in the Cabal file to Nixpkgs names properly. I'm not sure which of the two is more appropriate your this particular use case. Using post-process hooks to add those dependencies is almost certainly going to work fine, though.
