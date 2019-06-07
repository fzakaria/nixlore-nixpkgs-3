From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: improve support for crosscompiling to musl32
Date: Fri, 07 Jun 2019 13:18:13 +0000
Message-ID: <62817.rc291587721@nixpkgs.nixlore.dev>
In-Reply-To: <62817.patch.c6ecd1af5b1d@nixpkgs.nixlore.dev>
References: <62817@nixpkgs.nixlore.dev> <62817.patch.c6ecd1af5b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62817#discussion_r291587721
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -343,7 +343,9 @@ stdenv.mkDerivation {
>        hardening_unsupported_flags+=" stackprotector pic"
>      '' + optionalString (targetPlatform.libc == "newlib") ''
>        hardening_unsupported_flags+=" stackprotector fortify pie pic"
> -    '' + optionalString targetPlatform.isNetBSD ''
> +      '' + optionalString (targetPlatform.libc == "musl" && targetPlatform.isi686) ''

is this only a problem for i686, or 32 bit in general?
