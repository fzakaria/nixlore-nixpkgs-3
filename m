From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobuilder: init at 2018_04_28
Date: Sat, 12 May 2018 16:12:08 +0000
Message-ID: <40240.rc187776564@nixpkgs.nixlore.dev>
In-Reply-To: <40240.patch.37af5704f91c@nixpkgs.nixlore.dev>
References: <40240@nixpkgs.nixlore.dev> <40240.patch.37af5704f91c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40240#discussion_r187776564
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/distrobuilder/default.nix b/pkgs/tools/virtualization/distrobuilder/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, lib, pkgconfig, buildGoPackage, fetchgit, fetchhg, fetchbzr, fetchsvn
> +, makeWrapper, coreutils, gnupg, gnutar, squashfsTools}:
> +
> +buildGoPackage rec {
> +  name = "distrobuilder-unstable-${version}";

I would just call it "distrobuilder-${version}" here. Having the date already shows it's not a stable release.
