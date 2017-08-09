From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-setup: use `set -u`
Date: Wed, 09 Aug 2017 06:36:07 +0000
Message-ID: <28057.rc132100210@nixpkgs.nixlore.dev>
In-Reply-To: <28057.rc132093312@nixpkgs.nixlore.dev>
References: <28057@nixpkgs.nixlore.dev> <28057.rc132093312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28057#discussion_r132100210
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -13,35 +13,45 @@ set -o pipefail
> [...]
> +    local oldOpts="$(shopt -po nounset)"
> +    set +u # For hook itself and fallback logic
> +
>      local hookName="$1"
>      shift
>      local var="$hookName"
>      if [[ "$hookName" =~ Hook$ ]]; then var+=s; else var+=Hooks; fi
> +    local -a "var=(\${$var[@]})"

I believe you can use
```bash
hooksRef="${hookName%Hook}Hooks[@]"
hooks=("${!hooksRef}")
```
