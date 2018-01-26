From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib, glibc: Get rid of withTLS
Date: Fri, 26 Jan 2018 19:15:36 +0000
Message-ID: <34303.rc164198378@nixpkgs.nixlore.dev>
In-Reply-To: <34303.patch.8a20c0e90d46@nixpkgs.nixlore.dev>
References: <34303@nixpkgs.nixlore.dev> <34303.patch.8a20c0e90d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34303#discussion_r164198378
X-GitHub-Login: dezgeg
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

I think this is unused now as well.
