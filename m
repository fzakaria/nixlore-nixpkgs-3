From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: add patch to use utf-8 when LANG is unset
Date: Fri, 26 Jul 2019 16:54:43 +0000
Message-ID: <61202.rc307827440@nixpkgs.nixlore.dev>
In-Reply-To: <61202.rc307810825@nixpkgs.nixlore.dev>
References: <61202@nixpkgs.nixlore.dev> <61202.rc307810825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61202#discussion_r307827440
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -92,6 +92,11 @@ stdenv.mkDerivation ({
>          url = "https://salsa.debian.org/glibc-team/glibc/raw/49767c9f7de4828220b691b29de0baf60d8a54ec/debian/patches/localedata/locale-C.diff";
>          sha256 = "0irj60hs2i91ilwg5w7sqrxb695c93xg0ik7yhhq9irprd7fidn4";
>        })
> +      (fetchurl {
> +        url = "https://bugs.debian.org/cgi-bin/bugreport.cgi?att=1;bug=874160;filename=0001-Default-to-C.UTF-8-on-setlocale-.-if-no-env-vars-are.patch;msg=5";
> +        name = "0001-Default-to-C.UTF-8-on-setlocale-.-if-no-env-vars-are.patch";

https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=874160
