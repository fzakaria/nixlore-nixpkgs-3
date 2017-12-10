From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] makeWrapper: Use case not elif-chaining, and other cleanups
Date: Sun, 10 Dec 2017 23:44:01 +0000
Message-ID: <32552.rc155964741@nixpkgs.nixlore.dev>
In-Reply-To: <32552.patch.f377641daf0b@nixpkgs.nixlore.dev>
References: <32552@nixpkgs.nixlore.dev> <32552.patch.f377641daf0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32552#discussion_r155964741
X-GitHub-Login: orivej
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

This is not how people are using the wrapper. They embed arbitrary code with the `--run` directive which often accesses environment variables that may be undefined.
