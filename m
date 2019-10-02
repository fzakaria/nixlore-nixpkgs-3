From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] testdisk: deduplicating testdisk/photorec
Date: Wed, 02 Oct 2019 12:53:35 +0000
Message-ID: <69945.rc330530785@nixpkgs.nixlore.dev>
In-Reply-To: <69945.patch.bda58c465d57@nixpkgs.nixlore.dev>
References: <69945@nixpkgs.nixlore.dev> <69945.patch.bda58c465d57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69945#discussion_r330530785
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/testdisk/default.nix b/pkgs/tools/system/testdisk/default.nix
> @@ -0,0 +1,71 @@
> +{ mkDerivation
> +, stdenv
> +, fetchurl
> +, ncurses
> +, libuuid
> +, pkgconfig
> +, enableJpeg ? false, libjpeg ? null

Do we need so many options? Cannot users who want to disable `libjpeg` just do `testdisk.override { libjpeg = null; }`?
