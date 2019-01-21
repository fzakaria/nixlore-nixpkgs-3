From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: use github mirror
Date: Mon, 21 Jan 2019 13:04:44 +0000
Message-ID: <54419.rc249442359@nixpkgs.nixlore.dev>
In-Reply-To: <54419.patch.11fb1aab3bf5@nixpkgs.nixlore.dev>
References: <54419@nixpkgs.nixlore.dev> <54419.patch.11fb1aab3bf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54419#discussion_r249442359
X-GitHub-Login: ghost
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

Why is `fetchurlBoot` needed here?

When should the `rev` and `version` be updated?
