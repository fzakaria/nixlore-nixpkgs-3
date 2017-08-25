From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper: Cleanup of Nix
Date: Fri, 25 Aug 2017 16:17:26 +0000
Message-ID: <28556.rc135297839@nixpkgs.nixlore.dev>
In-Reply-To: <28556.patch.df7c305c4cba@nixpkgs.nixlore.dev>
References: <28556@nixpkgs.nixlore.dev> <28556.patch.df7c305c4cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28556#discussion_r135297839
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -320,7 +322,7 @@ stdenv.mkDerivation {
>        rm $out/nix-support/setup-hook.tmp
>  
>        # some linkers on some platforms don't support specific -z flags
> -      hardening_unsupported_flags=""
> +      export hardening_unsupported_flags=""

Without this `export`, `substitute` failed. but more more broadly I'm surprised it previously worked at all: `substituteAll` only crawls through the output of `env`, not `set`, yet it's important this variable be substituted. Maybe it was only on some branches exported?

CC @fpletz
