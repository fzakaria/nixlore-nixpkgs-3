From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] suil: 0.8.2 -> 0.8.4
Date: Mon, 06 Feb 2017 00:13:10 +0000
Message-ID: <22457.rc99504835@nixpkgs.nixlore.dev>
In-Reply-To: <22457.rc99484882@nixpkgs.nixlore.dev>
References: <22457@nixpkgs.nixlore.dev> <22457.rc99484882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22457#discussion_r99504835
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/suil/default.nix b/pkgs/development/libraries/audio/suil/default.nix
> @@ -1,15 +1,24 @@
> -{ stdenv, fetchurl, gtk2, lv2, pkgconfig, python, serd, sord, sratom, qt4 }:
> +{ stdenv, lib, fetchurl, gtk2, lv2, pkgconfig, python, serd, sord, sratom
> +, withQt4 ? true, qt4 ? null
> +, withQt5 ? false, qt5 ? null }:
> +
> +# I haven't found an XOR operator in nix...
> +assert withQt4 || withQt5;
> +assert !(withQt4 && withQt5);

Our dependencies are different. It's either ```qt4``` or ```with qt5; [ qtbase qttools ]```
