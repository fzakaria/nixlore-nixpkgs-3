From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: 6.1-20190112 -> 6.2
Date: Mon, 17 Feb 2020 18:20:13 +0000
Message-ID: <80016.rc380319939@nixpkgs.nixlore.dev>
In-Reply-To: <80016.rc380316726@nixpkgs.nixlore.dev>
References: <80016@nixpkgs.nixlore.dev> <80016.rc380316726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80016#discussion_r380319939
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -14,17 +14,17 @@
> [...]
>    # We cannot use fetchFromGitHub (which calls fetchzip)
>    # because we need to be able to use fetchurlBoot.
>    src = let
>      # Note the version needs to be adjusted.
> -    rev = "acb4184f8f69fddd052a3daa8c8675f4bf8ce369";
> +    rev = "v${version}";
>    in fetchurl {
>      url = "https://github.com/mirror/ncurses/archive/${rev}.tar.gz";

At least development versions got removed often, see 43e867a226a8dc5c9c968aeae1c526697c71cd32.
