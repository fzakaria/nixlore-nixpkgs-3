From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Android Cross compilation
Date: Mon, 26 Feb 2018 20:19:35 +0000
Message-ID: <35451.rc170722610@nixpkgs.nixlore.dev>
In-Reply-To: <35451.rc170679481@nixpkgs.nixlore.dev>
References: <35451@nixpkgs.nixlore.dev> <35451.rc170679481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35451#discussion_r170722610
X-GitHub-Login: Ericson2314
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

literally cargo culting some prior GHC on android work a year ago as per my comment above https://github.com/NixOS/nixpkgs/pull/35451#discussion_r170664249, haha. I was too busy hacking up the first draft of everything we've merged since to look into this.
