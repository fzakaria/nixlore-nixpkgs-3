From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cygwin fixes
Date: Tue, 23 May 2017 13:55:31 +0000
Message-ID: <26021.rc117997808@nixpkgs.nixlore.dev>
In-Reply-To: <26021.patch.f3c039ff8d41@nixpkgs.nixlore.dev>
References: <26021@nixpkgs.nixlore.dev> <26021.patch.f3c039ff8d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26021#discussion_r117997808
X-GitHub-Login: corngood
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

Tests fail without this
