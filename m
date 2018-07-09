From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] unixtools refactor
Date: Mon, 09 Jul 2018 16:53:17 +0000
Message-ID: <43259.rc201073959@nixpkgs.nixlore.dev>
In-Reply-To: <43259.rc201072453@nixpkgs.nixlore.dev>
References: <43259@nixpkgs.nixlore.dev> <43259.rc201072453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43259#discussion_r201073959
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/procps-ng/default.nix b/pkgs/os-specific/linux/procps-ng/default.nix
> @@ -1,4 +1,10 @@
> -{ lib, stdenv, fetchurl, ncurses, pkgconfig }:
> +{ lib, stdenv, fetchurl, ncurses, pkgconfig
> +
> +# procps is mostly Linux-only. Most commands require a running Linux
> +# system (or very similar like that found in Cygwin). The one
> +# exception is ‘watch’ which is portable enough to run on pretty much
> +# any UNIX-compatible system.
> +, watchOnly ? !(stdenv.isLinux || stdenv.isCygwin) }:

The correct fix for this mess would be for someone to step up and maintain a fork of procps with just watch enabled. But apparently no one has done that and I don't think anyone else wants to.
