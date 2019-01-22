From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: use github mirror
Date: Tue, 22 Jan 2019 00:18:09 +0000
Message-ID: <54419.rc249607796@nixpkgs.nixlore.dev>
In-Reply-To: <54419.rc249442359@nixpkgs.nixlore.dev>
References: <54419@nixpkgs.nixlore.dev> <54419.rc249442359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54419#discussion_r249607796
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -13,15 +13,18 @@
> [...]
> -  src = fetchurl {
> -    urls = [
> -      "https://invisible-mirror.net/archives/ncurses/current/ncurses-${version}.tgz"
> -      "ftp://ftp.invisible-island.net/ncurses/current/ncurses-${version}.tgz"
> -    ];
> -    sha256 = "10s9r1lci2zym401ddw4w9cb3jmgprjnzpzr08djl3mmr0vpqnx2";
> +  # We cannot use fetchFromGitHub (which calls fetchzip)
> +  # because we need to be able to use fetchurlBoot.

> ncurses is used when doing bootstrapping stdenv, where fetchurlBoot is only available..

Maybe just expand the comment with that.
