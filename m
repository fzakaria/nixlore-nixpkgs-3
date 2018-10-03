From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boohu: init at 0.10.0
Date: Wed, 03 Oct 2018 13:07:49 +0000
Message-ID: <47381.rc222301053@nixpkgs.nixlore.dev>
In-Reply-To: <47381.rc222273369@nixpkgs.nixlore.dev>
References: <47381@nixpkgs.nixlore.dev> <47381.rc222273369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47381#discussion_r222301053
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/boohu/default.nix b/pkgs/games/boohu/default.nix
> @@ -0,0 +1,38 @@
> +{stdenv, lib, fetchurl, buildGoPackage, ansiTag ? false}:

The basic version uses curses-like library [termbox-go](https://github.com/nsf/termbox-go). 
Ansi version does not need external dependencies. It is more portable and should work on all POSIX systems using `stty`.
This is similar to `nethack` and `nethack-x11`. Normal users don't have to deal with complicated things to build a package with this option. They'll just be able to choose `boohu-ansi` instead.
Perhaps I should remove  `platforms`? The package seems to be very portable.
