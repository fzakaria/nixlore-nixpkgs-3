From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostapd: add noscan mode
Date: Sun, 23 Jun 2019 20:37:25 +0000
Message-ID: <63699.rc296497197@nixpkgs.nixlore.dev>
In-Reply-To: <63699.patch.98deb873545d@nixpkgs.nixlore.dev>
References: <63699@nixpkgs.nixlore.dev> <63699.patch.98deb873545d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63699#discussion_r296497197
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hostapd/default.nix b/pkgs/os-specific/linux/hostapd/default.nix
> @@ -1,7 +1,11 @@
>  { stdenv, fetchurl, pkgconfig, libnl, openssl, sqlite ? null }:
>  
>  with stdenv.lib;
> -stdenv.mkDerivation rec {
> +let noScanPatch = fetchurl {

please inline that into patches = …
