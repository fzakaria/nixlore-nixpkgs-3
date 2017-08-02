From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Pass shellcheck and other cleanups
Date: Wed, 02 Aug 2017 18:54:24 +0000
Message-ID: <27879.rc130964923@nixpkgs.nixlore.dev>
In-Reply-To: <27879.patch.6463fd3d7e9b@nixpkgs.nixlore.dev>
References: <27879@nixpkgs.nixlore.dev> <27879.patch.6463fd3d7e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27879#discussion_r130964923
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/gnat-wrapper.sh b/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
> @@ -47,24 +52,20 @@ fi
> [...]
> -    n=0
> -    while [ $n -lt ${#params[*]} ]; do
> -        p=${params[n]}
> -        p2=${params[$((n+1))]}
> +    for p in "${params[@]}"; do
>          if [ "${p:0:3}" = -L/ ] && badPath "${p:2}"; then
> -            skip $p
> +            skip "${p:2}"

So the "skip" thing does say "bad path", but not knowing what flag it came from is strictly less useful. I'm conflicted.
