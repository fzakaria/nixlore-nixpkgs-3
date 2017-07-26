From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Unbreak stdenv
Date: Wed, 26 Jul 2017 04:43:28 +0000
Message-ID: <27650.rc129480815@nixpkgs.nixlore.dev>
In-Reply-To: <27650.rc129462605@nixpkgs.nixlore.dev>
References: <27650@nixpkgs.nixlore.dev> <27650.rc129462605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27650#discussion_r129480815
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -205,11 +205,16 @@ isScript() {
> [...]
>  # printf unfortunately will print a trailing newline regardless
> -printLines() {
> +printWords() {
>      [[ "$#" -gt 0 ]] || return 0
>      printf '%s\n' "$@"
>  }
>  
> +printWords() {

Err I meant to keep `printLines`, but I guess it's now unused so there's no point.
