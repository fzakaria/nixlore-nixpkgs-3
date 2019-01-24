From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmlint: 2.6.1 -> 2.8.0
Date: Thu, 24 Jan 2019 14:12:37 +0000
Message-ID: <52738.rc250619785@nixpkgs.nixlore.dev>
In-Reply-To: <52738.patch.e7ad1fb97770@nixpkgs.nixlore.dev>
References: <52738@nixpkgs.nixlore.dev> <52738.patch.e7ad1fb97770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52738#discussion_r250619785
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rmlint/default.nix b/pkgs/tools/misc/rmlint/default.nix
> @@ -1,26 +1,30 @@
> [...]
>      repo = "rmlint";
>      rev = "v${version}";
> -    sha256 = "1j09qk3zypw4my713q9g36kq37ggqd5v9vrs3h821p6p3qmmkdn8";
> +    sha256 = "1gc7gbnh0qg1kl151cv1ld87vhpm1v3pnkn7prhscdcc21jrg8nz";
>    };
>  
> -  configurePhase = "scons config";
> +  CFLAGS="-I${stdenv.lib.getDev utillinux}/include";

Does scons suspress our $NIX_CFLAGS_COMPILE variable? because adding `utillinux` to buildInputs will have the very same effect?
