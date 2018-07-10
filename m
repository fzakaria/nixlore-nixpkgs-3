From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] unixtools refactor
Date: Tue, 10 Jul 2018 14:33:46 +0000
Message-ID: <43259.rc201366738@nixpkgs.nixlore.dev>
In-Reply-To: <43259.rc201072453@nixpkgs.nixlore.dev>
References: <43259@nixpkgs.nixlore.dev> <43259.rc201072453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43259#discussion_r201366738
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

Yes that  would work but might be a little harder to maintain. The old watch derivation kind of worked like this the only problem was that it was pretty easy for it to become out of date - procps-ng was the only one updated. At least now CI we will have watch built as part of ```procps```.
