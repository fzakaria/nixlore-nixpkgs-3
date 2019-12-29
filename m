From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luksroot: yubikey fixes
Date: Sun, 29 Dec 2019 20:53:24 +0000
Message-ID: <71412.rc361871588@nixpkgs.nixlore.dev>
In-Reply-To: <71412.rc355190945@nixpkgs.nixlore.dev>
References: <71412@nixpkgs.nixlore.dev> <71412.rc355190945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71412#discussion_r361871588
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnfc/default.nix b/pkgs/development/libraries/libnfc/default.nix
> @@ -1,15 +1,25 @@
> [...]
> +, cmake, pkgconfig
> +, libusb, pcsclite, acsccid }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {
>    pname = "libnfc";
> -  version = "1.7.1";
> +  version = "2019-08-21";

Late response like no other, but it for building `ykchalresp-nfc`. Don't know if this before or after I committed but I thought the convention changed.
