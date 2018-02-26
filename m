From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Android Cross compilation
Date: Mon, 26 Feb 2018 17:55:38 +0000
Message-ID: <35451.rc170679481@nixpkgs.nixlore.dev>
In-Reply-To: <35451.patch.3a672cb7d219@nixpkgs.nixlore.dev>
References: <35451@nixpkgs.nixlore.dev> <35451.patch.3a672cb7d219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35451#discussion_r170679481
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -35,6 +36,16 @@ stdenv.mkDerivation rec {
> [...]
> +    #"--host=arm"
> +    "--enable-static"
> +    #"--disable-shared"
> +    #"--without-manpages"
> +    #"--without-debug"
> +    #"--without-termlib"
> +    #"--without-ticlib"
> +    "--without-cxx"

Probably want to remove all these commented-out lines, and de-duplicate what remains.

Just curious, why "--without-cxx"?
