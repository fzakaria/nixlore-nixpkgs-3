From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: Remove libGLU_combined
Date: Tue, 12 Nov 2019 00:06:37 +0000
Message-ID: <73261.rc344964683@nixpkgs.nixlore.dev>
In-Reply-To: <73261.patch.c9d8624ccddf@nixpkgs.nixlore.dev>
References: <73261@nixpkgs.nixlore.dev> <73261.patch.c9d8624ccddf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73261#discussion_r344964683
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -85987,7 +85987,7 @@ self: {
>  
>    "fltkhs" = callPackage
>      ({ mkDerivation, base, bytestring, c2hs, Cabal, directory, filepath
> -     , fltk14, libGLU_combined, mtl, OpenGLRaw, parsec, pkgconfig, text

This file is generated automatically.  If this is merged in as-is, it will be overwritten to use `libGLU_combined` again next time it is automatically generated.

Could you send a PR to [`cabal2nix`](https://github.com/NixOS/cabal2nix) teaching it to not use `libGLU_combined`?

I believe the line that needs changing is as follows:

https://github.com/NixOS/cabal2nix/blob/d19721cf8b5c0e712638e41a3d187fef31a21680/src/Distribution/Nixpkgs/Haskell/FromCabal/PostProcess.hs#L92

If you can't figure out the right syntax for this or can't figure how to compile it, then please open a PR with what you have, ping me, and I'll take a look at it and get it into shape.
