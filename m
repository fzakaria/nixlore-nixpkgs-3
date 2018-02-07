From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: init at 5.5.2
Date: Wed, 07 Feb 2018 23:11:29 +0000
Message-ID: <34681.rc166786984@nixpkgs.nixlore.dev>
In-Reply-To: <34681.patch.63a4cbfb4308@nixpkgs.nixlore.dev>
References: <34681@nixpkgs.nixlore.dev> <34681.patch.63a4cbfb4308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34681#discussion_r166786984
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -0,0 +1,97 @@
> +{ stdenv, lib, gnome2, fetchurl, pkgs, xlibs, udev, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  name = "postman-${version}";
> +  version = "5.5.2";
> +
> +  src = fetchurl {
> +    url = "https://dl.pstmn.io/download/version/${version}/linux64";

since you are only fetching the "source" for `x86_64-linux` you should also change `meta.platforms` to `[  "x86_64-linux" ]`.
