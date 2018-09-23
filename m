From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradient_halide: init at 2018-08-31
Date: Sun, 23 Sep 2018 08:13:53 +0000
Message-ID: <46349.rc219691539@nixpkgs.nixlore.dev>
In-Reply-To: <46349.patch.d8e305616dda@nixpkgs.nixlore.dev>
References: <46349@nixpkgs.nixlore.dev> <46349.patch.d8e305616dda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46349#discussion_r219691539
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gradient-halide/default.nix b/pkgs/development/compilers/gradient-halide/default.nix
> @@ -0,0 +1,62 @@
> +{ llvmPackages, lib, fetchFromGitHub, cmake
> +, libpng, libjpeg, mesa_noglu, eigen3_3, openblas
> +}:
> +
> +llvmPackages.stdenv.mkDerivation rec {
> +
> +  pversion = "2018-08-31";
> +  name = "gradient-halide-${builtins.replaceStrings ["_"] ["."] pversion}";

`replaceStrings` seems to be unneeded.
