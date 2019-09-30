From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] autoPatchelfHook: search a valid interpreter, or fail
Date: Mon, 30 Sep 2019 01:31:26 +0000
Message-ID: <66620.rc329384960@nixpkgs.nixlore.dev>
In-Reply-To: <66620.patch.254214ed0ff5@nixpkgs.nixlore.dev>
References: <66620@nixpkgs.nixlore.dev> <66620.patch.254214ed0ff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66620#discussion_r329384960
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -1,7 +1,14 @@
> [...]
>  
>  gatherLibraries() {
>      autoPatchelfLibs+=("$1/lib")
> +    if [ -f "$1/nix-support/dynamic-linker" ]; then
> +        autoPatchelfLinkers+=("$1/nix-support/dynamic-linker")
> +    fi
> +    if [ -f "$1/nix-support/dynamic-linker-m32" ]; then
> +        autoPatchelfLinkers+=("$1/nix-support/dynamic-linker-m32")

```suggestion
        autoPatchelfLinkers+="$(< "$1/nix-support/dynamic-linker-m32")"
```
