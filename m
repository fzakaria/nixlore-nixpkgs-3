From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] makeWrapper: Use case not elif-chaining, and other cleanups
Date: Mon, 11 Dec 2017 15:09:13 +0000
Message-ID: <32552.rc156098911@nixpkgs.nixlore.dev>
In-Reply-To: <32552.rc156096051@nixpkgs.nixlore.dev>
References: <32552@nixpkgs.nixlore.dev> <32552.rc156096051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32552#discussion_r156098911
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -30,88 +30,99 @@ assertExecutable() {
> [...]
> -    for ((n = 2; n < ${#params[*]}; n += 1)); do
> -        p="${params[$n]}"
> -
> -        if [[ "$p" == "--set" ]]; then
> -            varName="${params[$((n + 1))]}"
> -            value="${params[$((n + 2))]}"
> -            n=$((n + 2))
> +    while (( $# )); do

I suppose that is clearer; I've been using `(( $# ))` in a number such places for arg processing, so it's become idiomatic to me, but that doesn't make it clearer to others.
