From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "gcc-arm-embedded: remove"
Date: Sat, 15 Dec 2018 06:16:36 +0000
Message-ID: <52146.rc241940019@nixpkgs.nixlore.dev>
In-Reply-To: <52146.patch.4c9bbf01ef40@nixpkgs.nixlore.dev>
References: <52146@nixpkgs.nixlore.dev> <52146.patch.4c9bbf01ef40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52146#discussion_r241940019
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc-arm-embedded/default.nix b/pkgs/development/compilers/gcc-arm-embedded/default.nix
> @@ -0,0 +1,50 @@
> +{ stdenv, bzip2, patchelf, glibc, gcc, fetchurl, version, releaseType, sha256, ncurses

This file is not used in this partial revert (it was used only pre-gcc6 before the removing commit).

I'd think either drop it, or re-add gcc<6 to all-packages?
