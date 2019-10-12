From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.50 -> 5.51
Date: Sat, 12 Oct 2019 15:02:21 +0000
Message-ID: <69460.rc334241554@nixpkgs.nixlore.dev>
In-Reply-To: <69460.patch.1ec1fc26eb82@nixpkgs.nixlore.dev>
References: <69460@nixpkgs.nixlore.dev> <69460.patch.1ec1fc26eb82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69460#discussion_r334241554
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -1,13 +1,13 @@
>  { stdenv, fetchurl, pkgconfig, dbus, glib, alsaLib,
> -  python3, readline, udev, libical, systemd, fetchpatch,
> +  python3, readline, udev, libical, systemd,
>    enableWiimote ? false, enableMidi ? false, enableSixaxis ? false }:
>  
>  stdenv.mkDerivation rec {
> -  name = "bluez-5.50";
> +  name = "bluez-5.51";

Is it possible to switch to `pname` and `version`? I think it is useful to have a separate version field.

Doing that while we update to a new version might prevent rebuilding a lot of packages for a trivial change.
