From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: use github mirror
Date: Mon, 21 Jan 2019 13:55:39 +0000
Message-ID: <54419.rc249458194@nixpkgs.nixlore.dev>
In-Reply-To: <54419.rc249457589@nixpkgs.nixlore.dev>
References: <54419@nixpkgs.nixlore.dev> <54419.rc249457589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54419#discussion_r249458194
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -13,15 +13,18 @@
> [...]
> -    sha256 = "10s9r1lci2zym401ddw4w9cb3jmgprjnzpzr08djl3mmr0vpqnx2";
> +  # We cannot use fetchFromGitHub (which calls fetchzip)
> +  # because we need to be able to use fetchurlBoot.
> +  src = let
> +    # Note the version needs to be adjusted.
> +    rev = "acb4184f8f69fddd052a3daa8c8675f4bf8ce369";
> +  in fetchurl {
> +    url = "https://github.com/mirror/ncurses/archive/${rev}.tar.gz";

As far as I know the times where the generated archives could have different hashes is already some years ago.
