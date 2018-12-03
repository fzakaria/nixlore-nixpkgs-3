From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgpiod: init at 2018-10-07
Date: Mon, 03 Dec 2018 13:56:33 +0000
Message-ID: <51287.rc238276529@nixpkgs.nixlore.dev>
In-Reply-To: <51287.patch.b9090bead664@nixpkgs.nixlore.dev>
References: <51287@nixpkgs.nixlore.dev> <51287.patch.b9090bead664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51287#discussion_r238276529
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpiod/default.nix b/pkgs/development/libraries/libgpiod/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchgit, autoreconfHook, autoconf-archive, pkgconfig, kmod, enable-tools ? true }:
> +
> +stdenv.mkDerivation rec {
> +  name = "libgpiod-${version}";
> +  version = "2018-10-07";

Version should be:
```suggestion
  version = "unstable-2018-10-07";
```
Per the package naming guidelines:
> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".
