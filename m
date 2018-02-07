From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Xjump: init at 2.9.3
Date: Wed, 07 Feb 2018 22:59:11 +0000
Message-ID: <34706.rc166784446@nixpkgs.nixlore.dev>
In-Reply-To: <34706.rc166723625@nixpkgs.nixlore.dev>
References: <34706@nixpkgs.nixlore.dev> <34706.rc166723625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34706#discussion_r166784446
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xjump/default.nix b/pkgs/games/xjump/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, gcc, autoconf, automake, xorg, ... }:

Also, `callPackage` automatically searches `xorg`, so it might be better to have `libX11`, `libXt`, `libXpm` and `libXaw` as expression arguments.
