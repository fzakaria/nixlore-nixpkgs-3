From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] futhark: init at 0.6.2
Date: Sun, 22 Jul 2018 13:15:31 +0000
Message-ID: <43865.rc204239808@nixpkgs.nixlore.dev>
In-Reply-To: <43865.rc204236416@nixpkgs.nixlore.dev>
References: <43865@nixpkgs.nixlore.dev> <43865.rc204236416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43865#discussion_r204239808
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/futhark/default.nix b/pkgs/development/compilers/futhark/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  cabal2nixPackage = callPackage ./package.nix {};
> +  src = callPackage ./src.nix {};
> +
> +  package = cabal2nixPackage.overrideAttrs (drv: { inherit src; });
> +
> +  path = stdenv.lib.makeBinPath [ gcc ];
> +
> +  wrapped = symlinkJoin {

Makes it easy to patch a single file, since everything gets symlinked and I can just replace a symlink. Idris also uses this in its wrapper.

Alternative would be to do `ln -s ${package}/* $out; rm $out/bin; mkdir $out/bin; ln -s ${package}/bin/* $out/bin; rm $out/bin/futhark-c; rm $out/bin/futhark-opencl` and then the makeWrappers. I can do that if you prefer.
