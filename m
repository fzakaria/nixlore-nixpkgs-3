From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 2.2.128100.0627 -> 2.2.128200.0702
Date: Sat, 07 Jul 2018 12:48:58 +0000
Message-ID: <42922.rc200811579@nixpkgs.nixlore.dev>
In-Reply-To: <42922.patch.5668c80b4710@nixpkgs.nixlore.dev>
References: <42922@nixpkgs.nixlore.dev> <42922.patch.5668c80b4710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42922#discussion_r200811579
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -24,11 +30,17 @@ in stdenv.mkDerivation {
>    buildInputs = [
>      dbus glib libGL libX11 libXfixes libuuid libxcb qtbase qtdeclarative
>      qtlocation qtquickcontrols2 qtscript qtwebchannel qtwebengine
> +    libjpeg_turbo pciutils procps

I think `pciutils` and `procps` shouldn't be mentioned here. We specify them as build inputs as arguments in package args, but those shouldn't be discovered later by build script - we refer to those explicitly.

IMO `buildInputs` are formed from packages that are used implicitly by build script. pciutils and procps are noop here.
