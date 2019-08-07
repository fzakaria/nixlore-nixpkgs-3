From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup.sh: rewrite stripHash
Date: Wed, 07 Aug 2019 21:49:44 +0000
Message-ID: <66161.rc311778291@nixpkgs.nixlore.dev>
In-Reply-To: <66161.patch.b549b1400187@nixpkgs.nixlore.dev>
References: <66161@nixpkgs.nixlore.dev> <66161.patch.b549b1400187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66161#discussion_r311778291
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -802,14 +802,17 @@ dumpVars() {
> [...]
> +    local strippedName casematchOpt=0
>      # On separate line for `set -e`
> -    strippedName="$(basename "$1")"
> -    if echo "$strippedName" | grep -q '^[a-z0-9]\{32\}-'; then
> -        echo "$strippedName" | cut -c34-
> +    strippedName="$(basename -- "$1")"
> +    shopt -q nocasematch && casematchOpt=1
> +    shopt -u nocasematch

How often would this be set? By default we should have it unset. But, I guess it's always good to cover every possible case in utility functions like this.
