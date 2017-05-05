From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmvg: init at v1.1
Date: Fri, 05 May 2017 13:56:38 +0000
Message-ID: <25480.rc115001941@nixpkgs.nixlore.dev>
In-Reply-To: <25480.patch.c6385eb0f58d@nixpkgs.nixlore.dev>
References: <25480@nixpkgs.nixlore.dev> <25480.patch.c6385eb0f58d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25480#discussion_r115001941
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
> @@ -0,0 +1,50 @@
> +{ lib, stdenv, fetchgit, pkgconfig, cmake
> +, libjpeg ? null
> +, zlib ? null
> +, libpng ? null
> +, eigen ? null
> +, libtiff ? null

Do note that `callPackage` does pass flags that have default value (i.e. the default is currently to use all the optional dependencies, not to use the minimal set). General NixPkgs decision making on optional dependencies is based on «how often extra features are useful» vs. «total closure size change», and include-everything is quite a typical outcome (no change required here, just giving some context)
