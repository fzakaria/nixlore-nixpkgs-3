From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Sat, 07 Mar 2020 17:26:37 +0000
Message-ID: <80528.c596111072@nixpkgs.nixlore.dev>
In-Reply-To: <80528@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#issuecomment-596111072
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I tried to debug why when `luv` is built with `toLuaModule`, `nvim-client` complains with:

```
error: attribute 'rocksSubdir' missing, at /var/src/nixpkgs/pkgs/development/interpreters/lua-5/build-lua-package.nix:124:86
(use '--show-trace' to show detailed location information)
```

I tried adding that manually to luv's derivation after comparing it with the value of the `buildLuarocksPackage` generated `luv` derivation. Here are the missing files `luarocks install` creates and `cmake && make` don't:

```
├── luv-1.34.2-0-rocks
│   ├── luv
│   │   └── 1.34.2-0
│   │       ├── doc
│   │       │   ├── docs.md
│   │       │   ├── LICENSE.txt
│   │       │   └── README.md
│   │       ├── luv-1.34.2-0.rockspec
│   │       └── rock_manifest
│   └── manifest
```

`luv-1.34.2-0.rockspec` and what's in `docs/` can easily  be retrieved or superficially created, but the file `rock_manifest` contains:

```
rock_manifest = {
   doc = {
      ["LICENSE.txt"] = "3b83ef96387f14655fc854ddc3c6bd57",
      ["README.md"] = "0f18a578793f7eaf68f827dc5d9a187e",
      ["docs.md"] = "4622f9c76688774e9bb31a7e588034fa"
   },
   lib = {
      ["luv.so"] = "baff2d4777e17bd03a41172e0188e88d"
   },
   ["luv-1.34.2-0.rockspec"] = "66b6a8b3b69205b104767b5f1fa5ea4e"
}
```

Which seem to me like hashes of the resulting files. I can't imagine we can reproduce this file without `luarocks make` or `luarocks install`. I edited some of my previous comments to reflect this new revelation.

This new finding definitly points out beyond all doubt that upstream (luarocks and / or luv) need to be further patched in order to finally fix this. I'll put my further efforts on this once again I'll have time. If anyone else wants to help on this, please refer to https://github.com/luvit/luv/pull/459#issuecomment-592950786 for more info.
