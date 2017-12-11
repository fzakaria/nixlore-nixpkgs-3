From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] makeWrapper: Use case not elif-chaining, and other cleanups
Date: Mon, 11 Dec 2017 00:33:20 +0000
Message-ID: <32552.rc155966221@nixpkgs.nixlore.dev>
In-Reply-To: <32552.rc155964741@nixpkgs.nixlore.dev>
References: <32552@nixpkgs.nixlore.dev> <32552.rc155964741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32552#discussion_r155966221
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -30,88 +30,96 @@ assertExecutable() {
> [...]
> +    local -a flagsBefore=()
>  
>      assertExecutable "$original"
>  
>      mkdir -p "$(dirname "$wrapper")"
>  
> -    echo "#! $SHELL -e" > "$wrapper"
> +    echo "#! $SHELL -eu" > "$wrapper"

Good catch.
