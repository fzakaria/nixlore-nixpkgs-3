From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Write: init at 2.0.9 from Styluslabs
Date: Fri, 29 Jun 2018 12:01:46 +0000
Message-ID: <42574.rc199137362@nixpkgs.nixlore.dev>
In-Reply-To: <42574.rc198961265@nixpkgs.nixlore.dev>
References: <42574@nixpkgs.nixlore.dev> <42574.rc198961265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42574#discussion_r199137362
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/write_stylus/default.nix b/pkgs/applications/graphics/write_stylus/default.nix
> @@ -0,0 +1,54 @@
> +{ stdenv, lib, qt5, makeWrapper, fetchurl, makeDesktopItem }:

this is a specificity of qt: if you use `libsForQt5.callPackage` instead of callPackage, you can add `qtbase` and other attributes of qt5 directly as an argument. See as an example https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/digitalbitbox/default.nix#L13-L16 and https://github.com/NixOS/nixpkgs/blob/release-18.03/pkgs/top-level/all-packages.nix#L124
