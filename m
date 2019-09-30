From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] autoPatchelfHook: search a valid interpreter, or fail
Date: Mon, 30 Sep 2019 01:26:30 +0000
Message-ID: <66620.rc329384431@nixpkgs.nixlore.dev>
In-Reply-To: <66620.patch.254214ed0ff5@nixpkgs.nixlore.dev>
References: <66620@nixpkgs.nixlore.dev> <66620.patch.254214ed0ff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66620#discussion_r329384431
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -98,12 +105,38 @@ findDependency() {
>      return 1
>  }
>  
> +patchElfInterpreter() {
> +    local toPatch=$1
> +    local linkers=( \
> +        "$NIX_CC/nix-support/dynamic-linker" \

You don't need to use backslashes for continuations here, besides, why have `autoPatchelfLinkers` *and* `linkers` here again?
