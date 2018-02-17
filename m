From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: 1.3.52 -> 4.1.9 and refactor
Date: Sat, 17 Feb 2018 12:21:12 +0000
Message-ID: <34194.rc168920636@nixpkgs.nixlore.dev>
In-Reply-To: <34194.patch.ea6f8c3458fe@nixpkgs.nixlore.dev>
References: <34194@nixpkgs.nixlore.dev> <34194.patch.ea6f8c3458fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34194#discussion_r168920636
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/displaylink/default.nix b/pkgs/os-specific/linux/displaylink/default.nix
> @@ -1,66 +1,76 @@
> -{ stdenv, lib, fetchurl, unzip, utillinux,
> -  libusb1, evdi, systemd, makeWrapper, requireFile }:
> +{ stdenv, lib, fetchurl, unzip, utillinux, patchelfUnstable, bash,
> +  libusb1, evdi, systemd, makeWrapper, requireFile, buildFHSUserEnv, writeTextFile }:
>  
>  let
> +  version = "4.1.9";
> +  libPath = lib.makeLibraryPath [ stdenv.cc.cc utillinux libusb1 evdi ];

It's not used in code anymore.
