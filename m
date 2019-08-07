From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup.sh: rewrite stripHash
Date: Wed, 07 Aug 2019 23:00:14 +0000
Message-ID: <66161.rc311797006@nixpkgs.nixlore.dev>
In-Reply-To: <66161.rc311778291@nixpkgs.nixlore.dev>
References: <66161@nixpkgs.nixlore.dev> <66161.rc311778291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66161#discussion_r311797006
X-GitHub-Login: lilyball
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

It's unset by default, but a package that sets it as part of one of their build scripts shouldn't cause the function to change behavior.

We could just elect to skip this entirely. The results of doing so are that if you do `shopt -s nocasematch` then `stripHash` will start stripping hashes containing uppercase characters too, whereas the default behavior is to only strip hashes containing lowercase characters. Ultimately not a big deal, but it was easy enough to avoid.
