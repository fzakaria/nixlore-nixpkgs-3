From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbdd: bump revision
Date: Wed, 02 Jan 2019 21:25:31 +0000
Message-ID: <53211.rc244859048@nixpkgs.nixlore.dev>
In-Reply-To: <53211.patch.9ff9eec252d1@nixpkgs.nixlore.dev>
References: <53211@nixpkgs.nixlore.dev> <53211.patch.9ff9eec252d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53211#discussion_r244859048
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/kbdd/default.nix b/pkgs/applications/window-managers/kbdd/default.nix
> @@ -1,12 +1,13 @@
> -{ stdenv, fetchgit, pkgconfig, dbus-glib, autoreconfHook, xorg }:
> +{ stdenv, fetchFromGitHub, pkgconfig, dbus-glib, autoreconfHook, xorg }:
>  
>  stdenv.mkDerivation rec {
>    name = "kbdd";

This name is missing a version.
```suggestion
  pname = "kbdd";
  version = "unstable-2017-01-29";
```

`pname` and `version` attribute get combined into `name`.

We format the `version` like that when it's not a release and is just a commit from the repo.

> https://nixos.org/nixpkgs/manual/#sec-package-naming
