From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashpay: 0.12.055 -> 0.12.1.3
Date: Sat, 11 Mar 2017 16:59:57 +0000
Message-ID: <23580.rc105537459@nixpkgs.nixlore.dev>
In-Reply-To: <23580.patch.d4d251d1e7dc@nixpkgs.nixlore.dev>
References: <23580@nixpkgs.nixlore.dev> <23580.patch.d4d251d1e7dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23580#discussion_r105537459
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/dashpay.nix b/pkgs/applications/altcoins/dashpay.nix
> @@ -1,25 +1,41 @@
> [...]
> +{ fetchFromGitHub, stdenv, pkgconfig, autoreconfHook
>  , openssl, db48, boost, zlib, miniupnpc
> -, qt4, qrencode, glib, protobuf, yasm
> -, utillinux }:
> +, qrencode, glib, protobuf, yasm, libevent
> +, utillinux
> +, with_gui ? true, qt4
> +, enable_upnp ? false

Convention is to use `camelCase`, e.g. `withGui`.
