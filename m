From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: Hygiene and `set -u`
Date: Fri, 04 Aug 2017 00:15:24 +0000
Message-ID: <27672.rc131288593@nixpkgs.nixlore.dev>
In-Reply-To: <27672.patch.2493454e13c2@nixpkgs.nixlore.dev>
References: <27672@nixpkgs.nixlore.dev> <27672.patch.2493454e13c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27672#discussion_r131288593
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -99,11 +107,11 @@ fi
> [...]
>  if [ "$NIX_ENFORCE_NO_NATIVE" = 1 ]; then
>      rest=()
> -    for i in "${params[@]}"; do
> -        if [[ "$i" = -m*=native ]]; then
> -            skip $i
> +    for p in "${params[@]}"; do
> +        if [[ "$p" = -m*=native ]]; then
> +            skip "$p"

nice rename
