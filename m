From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redisinsight: 3.6.0 -> 3.12.0
Date: Sat, 19 Dec 2026 16:37:16 +0000
Message-ID: <553443.rc4988821564@nixpkgs.nixlore.dev>
In-Reply-To: <553443.rc4984307620@nixpkgs.nixlore.dev>
References: <553443@nixpkgs.nixlore.dev> <553443.rc4984307620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553443#discussion_r4988821564
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Sorry, I overstated this. It seems like another library loads libstdc before better-sqlite3, so it works. But the build still uses pre-built binaries, which is a bad practice

```sh
$ out=$(nix-build -A redisinsight)
$ sqlite="$out/share/redisinsight/app/resources/app.asar.unpacked/node_modules/better-sqlite3"
$ ls "$sqlite/prebuilds"
darwin-arm64.node  linux-arm64.node      linuxmusl-x64.node  win32-arm64.node
darwin-x64.node    linuxmusl-arm64.node  linux-x64.node      win32-x64.node
```

Compared to the build after my fix:

```sh
$ out=/nix/store/kpwz86gcs4d667s5jpr48s2plga80lwy-redisinsight-3.12.0
$ sqlite="$out/share/redisinsight/app/resources/app.asar.unpacked/node_modules/better-sqlite3"
$ ls "$sqlite/prebuilds"
ls: cannot access '/nix/store/kpwz86gcs4d667s5jpr48s2plga80lwy-redisinsight-3.12.0/share/redisinsight/app/resources/app.asar.unpacked/node_modules/better-sqlite3/prebuilds': No such file or directory
$ tree $sqlite/build
/nix/store/kpwz86gcs4d667s5jpr48s2plga80lwy-redisinsight-3.12.0/share/redisinsight/app/resources/app.asar.unpacked/node_modules/better-sqlite3/build
├── deps
│   └── sqlite3.Makefile
└── Release
    ├── better_sqlite3.node
    ├── obj
    │   └── gen
    │       └── sqlite3
    │           ├── sqlite3.c
    │           ├── sqlite3ext.h
    │           └── sqlite3.h
    └── test_extension.node

6 directories, 6 files
```
