From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redisinsight: 3.6.0 -> 3.12.0
Date: Fri, 18 Dec 2026 22:57:53 +0000
Message-ID: <553443.rc4984307620@nixpkgs.nixlore.dev>
In-Reply-To: <553443.patch.f0f1bb99fd90@nixpkgs.nixlore.dev>
References: <553443@nixpkgs.nixlore.dev> <553443.patch.f0f1bb99fd90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553443#discussion_r4984307620
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218225753.eUQHb2T0LkVaVBj9lg3Nc-DnC_IqxKKY65qquldL7zM@z>

> diff --git a/pkgs/by-name/re/redisinsight/package.nix b/pkgs/by-name/re/redisinsight/package.nix
> @@ -83,28 +74,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    rm -r "$npm_config_cache"
>      cd redisinsight
> -    yarnOfflineCache="$innerOfflineCache" yarnConfigHook
> -    cd api
> -    yarnOfflineCache="$apiOfflineCache" yarnConfigHook
> -    cd ../..
> +    npmDeps="$innerOfflineCache" npmConfigHook
> +    npm run postinstall

`better-sqlite3` doesn't get built and uses prebuilt binaries. This crashes `redisinsight` with `libstdc++.so.6: cannot open shared object file`. We should build it explicitly

```suggestion

    pushd node_modules/better-sqlite3
    rm -r prebuilds
    node "$npm_config_node_gyp" rebuild --release --nodedir=${electron.headers}
    popd

```
