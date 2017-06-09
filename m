From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cygwin fixes
Date: Fri, 09 Jun 2017 23:07:19 +0000
Message-ID: <26021.rc121238161@nixpkgs.nixlore.dev>
In-Reply-To: <26021.rc117997808@nixpkgs.nixlore.dev>
References: <26021@nixpkgs.nixlore.dev> <26021.rc117997808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26021#discussion_r121238161
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -7539,15 +7539,17 @@ let self = _self // overrides; _self = with self; {
> [...]
>      NIX_CFLAGS_LINK = stdenv.lib.optional (stdenv.isFreeBSD || stdenv.isDarwin || stdenv.isCygwin) "-lintl";
>      src = fetchurl {
>        url = mirror://cpan/authors/id/P/PV/PVANDRY/gettext-1.05.tar.gz;
>        sha256 = "15262a00vx714szpx8p2z52wxkz46xp7acl72znwjydyq4ypydi7";
>      };
> -  };
> +  } // stdenv.lib.optionalAttrs stdenv.isCygwin {
> +    LANG="C";

I think it is safe to set this on all platforms.
