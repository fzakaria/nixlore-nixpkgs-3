From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xorg: allow overriding via overrideScope'
Date: Mon, 10 Sep 2018 20:24:59 +0000
Message-ID: <45328.rc216460292@nixpkgs.nixlore.dev>
In-Reply-To: <45328.patch.88cd633ea4de@nixpkgs.nixlore.dev>
References: <45328@nixpkgs.nixlore.dev> <45328.patch.88cd633ea4de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45328#discussion_r216460292
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13467,21 +13467,16 @@ with pkgs;
> [...]
> -    inherit clangStdenv fetchurl fetchgit fetchpatch stdenv intltool freetype fontconfig
> -      libxslt expat libpng zlib perl mesa_drivers spice-protocol libunwind
> -      dbus libuuid openssl gperf m4 libevdev tradcpp libinput mcpp makeWrapper autoreconfHook
> -      autoconf automake libtool mtdev pixman libGL libGLU
> -      cairo epoxy;
> -    inherit (buildPackages) pkgconfig xmlto asciidoc flex bison;
> -    inherit (darwin) apple_sdk cf-private libobjc;
> +  xorg = recurseIntoAttrs ((lib.callPackagesWith pkgs ../servers/x11/xorg {

You actually want `callPackageWith`. `callPackagesWith` will push the `override` into the inner attributes which is no longer correct.
