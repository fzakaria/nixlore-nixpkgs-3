From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgcc: Init at 7.3.0
Date: Wed, 25 Jul 2018 00:53:35 +0000
Message-ID: <44069.rc204954659@nixpkgs.nixlore.dev>
In-Reply-To: <44069.patch.310cb761359b@nixpkgs.nixlore.dev>
References: <44069@nixpkgs.nixlore.dev> <44069.patch.310cb761359b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44069#discussion_r204954659
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gcc/libgcc/default.nix b/pkgs/development/libraries/gcc/libgcc/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +    export CPP=${buildPackages.stdenv.cc}/bin/$CPP
> +    export CXX=${buildPackages.stdenv.cc}/bin/$CXX
> +    export LD=${buildPackages.stdenv.cc.bintools}/bin/$LD
> +
> +    export AS_FOR_TARGET=${stdenvNoLibs.cc}/bin/$AS_FOR_TARGET
> +    export CC_FOR_TARGET=${stdenvNoLibs.cc}/bin/$CC_FOR_TARGET
> +    export CPP_FOR_TARGET=${stdenvNoLibs.cc}/bin/$CPP_FOR_TARGET
> +    export LD_FOR_TARGET=${stdenvNoLibs.cc.bintools}/bin/$LD_FOR_TARGET

This, GHC, and the cmake setup hook all demonstrate that we really need to change binutils-wrapper to make these full paths across the board, not just names on the PATH.
