From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echoip: Init at unstable-2018-11-20
Date: Fri, 23 Nov 2018 22:46:10 +0000
Message-ID: <50965.rc236024386@nixpkgs.nixlore.dev>
In-Reply-To: <50965@nixpkgs.nixlore.dev>
References: <50965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50965#discussion_r236024386
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/echoip/default.nix b/pkgs/applications/misc/echoip/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "echoip-${version}";
> +  version = "20181120-${lib.strings.substring 0 7 rev}";

This should be  `unstable-2018-11-20`

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23". 

##### https://nixos.org/nixpkgs/manual/#sec-package-naming
