From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx-config-formatter: Init at 2016-06-16
Date: Fri, 27 Jan 2017 16:43:02 +0000
Message-ID: <22179.rc98241293@nixpkgs.nixlore.dev>
In-Reply-To: <22179.rc98231771@nixpkgs.nixlore.dev>
References: <22179@nixpkgs.nixlore.dev> <22179.rc98231771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22179#discussion_r98241293
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nginx-config-formatter/default.nix b/pkgs/tools/misc/nginx-config-formatter/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchFromGitHub, python3 }:
> +
> +stdenv.mkDerivation rec {
> +  version = "2016-06-16";
> +  name = "nginx-config-formatter-${version}";

Yeah, but later when, e.g., version 1.0 is released I believe `nix-env -u` will break anyway since `1.0 < 2016-06-16` and the user would have to manually force a package update.
