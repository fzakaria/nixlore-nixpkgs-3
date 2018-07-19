From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps: enable systemd support when available
Date: Thu, 19 Jul 2018 15:22:34 +0000
Message-ID: <43817.rc203769413@nixpkgs.nixlore.dev>
In-Reply-To: <43817.patch.86b097432aef@nixpkgs.nixlore.dev>
References: <43817@nixpkgs.nixlore.dev> <43817.patch.86b097432aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43817#discussion_r203769413
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/procps-ng/default.nix b/pkgs/os-specific/linux/procps-ng/default.nix
> @@ -1,4 +1,6 @@
> -{ lib, stdenv, fetchurl, ncurses, pkgconfig }:
> +{ lib, stdenv, fetchurl, ncurses, pkgconfig
> +, systemd ? null

This is not the correct way to do this. For instance on macOS systems systemd will not be null - it just won't build because it is linux-only. The closest to a correct solution is something like this:

```
{ lib, stdenv, fetchurl, ncurses, pkgconfig
, withSystemd ? stdenv.isLinux, systemd
```
