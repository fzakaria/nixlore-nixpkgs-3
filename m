From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netdata: update build config
Date: Wed, 03 Jul 2019 18:10:08 +0000
Message-ID: <64241.rc300091993@nixpkgs.nixlore.dev>
In-Reply-To: <64241.patch.bd170cbef6c9@nixpkgs.nixlore.dev>
References: <64241@nixpkgs.nixlore.dev> <64241.patch.bd170cbef6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64241#discussion_r300091993
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -1,6 +1,16 @@
> -{ stdenv, fetchurl, autoreconfHook, pkgconfig, zlib, libuuid, libossp_uuid, CoreFoundation, IOKit, lm_sensors }:
> +{ stdenv, fetchurl, autoreconfHook, pkgconfig
> +, CoreFoundation, IOKit, libossp_uuid
> +, curl, libcap,  libuuid, lm_sensors, zlib
> +, withCups ? false, cups
> +, withDBengine ? true, libuv, lz4, judy
> +, withIpmi ? true, freeipmi

put `!stdenv.isDarwin` here as well.
