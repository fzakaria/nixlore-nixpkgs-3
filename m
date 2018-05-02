From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gcc8: init at 8.1.0
Date: Wed, 02 May 2018 18:46:46 +0000
Message-ID: <39866.rc185600340@nixpkgs.nixlore.dev>
In-Reply-To: <39866.patch.51ac1d8df08d@nixpkgs.nixlore.dev>
References: <39866@nixpkgs.nixlore.dev> <39866.patch.51ac1d8df08d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39866#discussion_r185600340
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
> @@ -0,0 +1,525 @@
> [...]
> +stdenv.mkDerivation ({
> +  name = "${name}${if stripped then "" else "-debug"}-${version}" + crossNameAddon;
> +
> +  builder = ../builder.sh;
> +
> +  src = fetchurl {
> +    url = "mirror://gcc/releases/gcc-${version}/gcc-${version}.tar.xz";
> +    /* sha256 = "0p71bij6bfhzyrs8676a8jmpjsfz392s2rg862sdnsk30jpacb43"; */

Remove the gcc7 hash, please :).
