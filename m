From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmvg: init at v1.1
Date: Fri, 05 May 2017 12:56:20 +0000
Message-ID: <25480.rc114989398@nixpkgs.nixlore.dev>
In-Reply-To: <25480.rc114988425@nixpkgs.nixlore.dev>
References: <25480@nixpkgs.nixlore.dev> <25480.rc114988425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25480#discussion_r114989398
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
> @@ -0,0 +1,46 @@
> +{ lib, stdenv, fetchgit, pkgconfig, cmake, gnumake, glibc
> +, enableJpeg ? false, libjpeg

This is how it's done in OpenCV, which has a similar build system and also relies on boolean conditions to determine appropriate CMake flags. While those CMake flags aren't included in this initial push, I'm making a PR to include them. If you'd like, I can include them in this PR (I'll squash it)
