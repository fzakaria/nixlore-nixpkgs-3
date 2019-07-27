From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectral: v2019-03-03 -> v2019-08-15
Date: Sat, 27 Jul 2019 15:20:58 +0000
Message-ID: <65354.rc307968355@nixpkgs.nixlore.dev>
In-Reply-To: <65354.patch.bfb0ac357e3d@nixpkgs.nixlore.dev>
References: <65354@nixpkgs.nixlore.dev> <65354.patch.bfb0ac357e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65354#discussion_r307968355
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/spectral/default.nix b/pkgs/applications/networking/instant-messengers/spectral/default.nix
> @@ -8,35 +8,20 @@
> [...]
> -  inherit (stdenv) lib;
> -
> -  qml2ImportPath = lib.concatMapStringsSep ":" qmlPath [
> -    qtbase.bin qtdeclarative.bin qtquickcontrols2.bin qtgraphicaleffects qtmultimedia
> -  ];
> -
> -in stdenv.mkDerivation rec {
> +stdenv.mkDerivation rec {

The preferred way to do this is use `mkDerivation` instead of `stdenv.mkDerivation`, so that you do not need to call `wrapQtAppsHook` directly. `mkDerivation` also sets some Qt-specific build flags. Please refer to [the manual](https://hydra.nixos.org/build/96804884/download/1/nixpkgs/manual.html#sec-language-qt) for more information.
