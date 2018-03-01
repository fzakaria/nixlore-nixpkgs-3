From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome3: switch to updateScript
Date: Thu, 01 Mar 2018 02:12:52 +0000
Message-ID: <33086.rc171446488@nixpkgs.nixlore.dev>
In-Reply-To: <33086.patch.cc1d6fcbcb83@nixpkgs.nixlore.dev>
References: <33086@nixpkgs.nixlore.dev> <33086.patch.cc1d6fcbcb83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33086#discussion_r171446488
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/update.nix b/pkgs/desktops/gnome-3/update.nix
> @@ -0,0 +1,11 @@
> +{ lib, writeScript, python3, common-updater-scripts, coreutils, gnugrep, gnused }:
> +{ packageName, attrPath ? packageName, versionPolicy ? "odd-unstable" }:
> +
> +let
> +  python = python3.withPackages (p: [ p.requests ]);
> +in writeScript "update-${packageName}" ''

I do not really like that this creates a derivation per package updated but `maintainers/scripts/update.nix` is quite limited.
