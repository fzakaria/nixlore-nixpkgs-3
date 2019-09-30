From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] autoPatchelfHook: search a valid interpreter, or fail
Date: Mon, 30 Sep 2019 01:24:53 +0000
Message-ID: <66620.rc329384288@nixpkgs.nixlore.dev>
In-Reply-To: <66620.patch.254214ed0ff5@nixpkgs.nixlore.dev>
References: <66620@nixpkgs.nixlore.dev> <66620.patch.254214ed0ff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66620#discussion_r329384288
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -98,12 +105,38 @@ findDependency() {
> [...]
> +    local linkers=( \
> +        "$NIX_CC/nix-support/dynamic-linker" \
> +        "$NIX_CC/nix-support/dynamic-linker-m32" \
> +        "${autoPatchelfLinkers[@]}" \
> +    )
> +
> +    echo "searching an '$(getSoArch "$toPatch")' interpreter for $toPatch" >&2
> +    for f in "${linkers[@]}"; do

```suggestion
    for interpreter in "${interpreters[@]}"; do
```
