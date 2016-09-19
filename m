From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lshw: 02.17b -> 02.18b
Date: Mon, 19 Sep 2016 19:41:51 +0000
Message-ID: <18482.rc79472343@nixpkgs.nixlore.dev>
In-Reply-To: <18482.patch.82336186912a@nixpkgs.nixlore.dev>
References: <18482@nixpkgs.nixlore.dev> <18482.patch.82336186912a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18482#discussion_r79472343
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lshw/default.nix b/pkgs/tools/system/lshw/default.nix
> @@ -1,27 +1,33 @@
> -{ stdenv, fetchurl
> -, withGUI? false, gtk? null, pkgconfig? null, sqlite? null  # compile GUI
> - }:
> -stdenv.mkDerivation rec {
> +{ stdenv, lib, fetchurl, fetchpatch
> +, withGUI ? false, gtk2, pkgconfig, sqlite # compile GUI

@rasendubi I've got a bit of an experience to report when `? null`s can backfire. While doing a lot of renaming (gtk -> gtk2 and the like mostly) eval and nox missed a lot of packages with non-existing definition under `? null`.
Also I've seen packages using `? null`, but not using assertions.

When `import`ing packages without `? null`s you seem to have to explicitly add `a = null`, but it may prevent the situation like the before mentioned one.

Regarding difference between platforms -- I'm not sure how this could happen (btw, if you remember any examples, please share them; I'll write too if I'd stumble upon one), but if there is a situation like this -- it needs to be fixed anyway, right?
