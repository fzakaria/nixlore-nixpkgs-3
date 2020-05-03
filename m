From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xp-pen-g430: rename to pentablet-driver & 20190820 -> 1.2.13.1
Date: Sun, 03 May 2020 19:29:16 +0000
Message-ID: <86666.rc419148250@nixpkgs.nixlore.dev>
In-Reply-To: <86666.rc419146622@nixpkgs.nixlore.dev>
References: <86666@nixpkgs.nixlore.dev> <86666.rc419146622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86666#discussion_r419148250
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/pentablet-driver/default.nix b/pkgs/misc/drivers/pentablet-driver/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, mkDerivation, fetchzip, autoPatchelfHook, libusb1, libX11, libXtst, qtbase, libglvnd }:
> +
> +mkDerivation rec {

Yep, i replaced it with `wrapQtAppsHook` as this is preffered, at least thats what I've been told on [another PR](https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-617983911).
