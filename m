From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: Use alternative interpreters in multilib envs
Date: Thu, 06 Dec 2018 18:10:05 +0000
Message-ID: <51588.rc239556935@nixpkgs.nixlore.dev>
In-Reply-To: <51588.rc239309048@nixpkgs.nixlore.dev>
References: <51588@nixpkgs.nixlore.dev> <51588.rc239309048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51588#discussion_r239556935
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -97,9 +102,14 @@ findDependency() {
> [...]
> -    local dep rpath="" toPatch="$1"
> +    local dep interpreter rpath="" toPatch="$1"
> +
> +    if [ "$(getElfClass "$toPatch")" = "ELF32" ]; then
> +        interpreter=$(< "@ld32@")
> +    else
> +        interpreter=$(< "@ld@")
> +    fi

Ah, this makes sense. Package authors would have to use `stdenv_32bit` to get multilib support, but it would remove the need to hardcode the interpreter paths per-architecture. I'll try this.
