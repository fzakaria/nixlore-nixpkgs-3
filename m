From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blsd: init at unstable-2017-07-27
Date: Sat, 16 Dec 2017 23:13:38 +0000
Message-ID: <32569.rc157353740@nixpkgs.nixlore.dev>
In-Reply-To: <32569.patch.72c5514202d1@nixpkgs.nixlore.dev>
References: <32569@nixpkgs.nixlore.dev> <32569.patch.72c5514202d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32569#discussion_r157353740
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/blsd/default.nix b/pkgs/tools/misc/blsd/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub, pkgconfig, libgit2 }:
> +
> +buildGoPackage rec {
> +  name = "blsd-${version}";
> +  version = "unstable-2017-07-27";

The version begins with a digit, so unstable is not part of the version, but the suffix of the name. (And for packages which are unlikely to ever have a version number it is fine to drop it.)
