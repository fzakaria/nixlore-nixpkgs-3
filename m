From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luksroot: yubikey fixes
Date: Sun, 08 Dec 2019 14:41:16 +0000
Message-ID: <71412.rc355190945@nixpkgs.nixlore.dev>
In-Reply-To: <71412.patch.9ee642755029@nixpkgs.nixlore.dev>
References: <71412@nixpkgs.nixlore.dev> <71412.patch.9ee642755029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71412#discussion_r355190945
X-GitHub-Login: lassulus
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

why do we need an unstable version for this? also the version should be "unstable-2019-08-21" then
