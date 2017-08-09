From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-setup: use `set -u`
Date: Wed, 09 Aug 2017 05:30:46 +0000
Message-ID: <28057.rc132093312@nixpkgs.nixlore.dev>
In-Reply-To: <28057.patch.81194eef45e2@nixpkgs.nixlore.dev>
References: <28057@nixpkgs.nixlore.dev> <28057.patch.81194eef45e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28057#discussion_r132093312
X-GitHub-Login: Ericson2314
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

Yes, this abomination actually works.
