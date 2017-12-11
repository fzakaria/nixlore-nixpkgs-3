From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] makeWrapper: Use case not elif-chaining, and other cleanups
Date: Mon, 11 Dec 2017 15:11:45 +0000
Message-ID: <32552.rc156099647@nixpkgs.nixlore.dev>
In-Reply-To: <32552.rc156095381@nixpkgs.nixlore.dev>
References: <32552@nixpkgs.nixlore.dev> <32552.rc156095381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32552#discussion_r156099647
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -30,88 +30,99 @@ assertExecutable() {
> [...]
> -        if [[ "$p" == "--set" ]]; then
> -            varName="${params[$((n + 1))]}"
> -            value="${params[$((n + 2))]}"
> -            n=$((n + 2))
> +    while (( $# )); do
> +    case "$1" in
> +        --set)
> +            local varName="$2"

That's true, but based on feedback, I've been doing this sort of quoting for consistency since https://github.com/NixOS/nixpkgs/pull/27614
