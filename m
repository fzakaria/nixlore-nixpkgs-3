From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] makeWrapper: Use case not elif-chaining, and other cleanups
Date: Mon, 11 Dec 2017 15:11:42 +0000
Message-ID: <32552.rc156099638@nixpkgs.nixlore.dev>
In-Reply-To: <32552.rc156096051@nixpkgs.nixlore.dev>
References: <32552@nixpkgs.nixlore.dev> <32552.rc156096051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32552#discussion_r156099638
X-GitHub-Login: zimbatm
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

Yeah it depends which subset of bash you are using. I have been doing bash for quite a bit and am not familiar with that construct but it doesn't mean I am the norm either ^_^
