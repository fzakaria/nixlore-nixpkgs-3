From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: init at 3.4.1
Date: Sun, 31 May 2020 04:55:07 +0000
Message-ID: <87258.rc432909731@nixpkgs.nixlore.dev>
In-Reply-To: <87258.patch.a937391fac7e@nixpkgs.nixlore.dev>
References: <87258@nixpkgs.nixlore.dev> <87258.patch.a937391fac7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87258#discussion_r432909731
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -0,0 +1,139 @@
> +{ stdenv, fetchFromGitHub, python, zip, makeWrapper, fetchurl, pkgconfig, git
> +, rsync, makeDesktopItem, runtimeShell, writeScript, runCommand
> +, nodejs, yarn, libsecret, xorg, ripgrep, electron }:
> +
> +with stdenv.lib;

Is this even being used outside of the `meta` attribute? It’s a lot more common to use `meta = with stdenv.lib; { … }` than to import it like this at the top level.

If you do need easy access to `lib` it’s also more common to do something like `let inherit (stdenv) lib; in` or just put `lib` in the arguments.
