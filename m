From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib, glibc: Get rid of withTLS
Date: Fri, 26 Jan 2018 20:07:40 +0000
Message-ID: <34303.rc164210531@nixpkgs.nixlore.dev>
In-Reply-To: <34303.rc164198378@nixpkgs.nixlore.dev>
References: <34303@nixpkgs.nixlore.dev> <34303.rc164198378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34303#discussion_r164210531
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -191,7 +190,7 @@ stdenv.mkDerivation ({
>      libc_cv_c_cleanup=yes
>      libc_cv_gnu89_inline=yes
>      # Only due to a problem in gcc configure scripts:
> -    libc_cv_sparc64_tls=${if cross.withTLS then "yes" else "no"}
> +    libc_cv_sparc64_tls=yes

Oh figured as much and was going to try to make this not a cross mass rebuild, but it is already. Good catch.
