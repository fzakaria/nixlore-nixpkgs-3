From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-go: use npm module
Date: Wed, 08 Apr 2020 17:41:33 +0000
Message-ID: <82723.rc405700394@nixpkgs.nixlore.dev>
In-Reply-To: <82723.patch.5e1f664554cf@nixpkgs.nixlore.dev>
References: <82723@nixpkgs.nixlore.dev> <82723.patch.5e1f664554cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82723#discussion_r405700394
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -121,9 +121,13 @@ self: super: {
>  
>    coc-go = super.coc-go.overrideAttrs(old: {
>      preFixup = ''
> -      substituteInPlace "$out"/share/vim-plugins/coc-go/src/utils/tools.ts \
> +      substituteInPlace "$out"/share/vim-plugins/coc-go/lib/utils/tools.js \

This doesn't look right on master
```
[10:40:44] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ tree ./result
./result
└── share
    └── vim-plugins
        └── coc-go
            ├── LICENSE
            ├── package.json
            ├── README.md
            ├── scripts
            │   ├── link.js
            │   ├── update-commands.js
            │   ├── update-options-interface.js
            │   ├── update-options.sh
            │   ├── update-snippets.js
            │   └── update-tables.sh
            ├── snippets
            │   ├── go.json
            │   └── gomod.json
            ├── src
            │   ├── binaries.ts
            │   ├── commands.ts
            │   ├── editor.ts
            │   ├── extension.ts
            │   └── utils
            │       ├── config.ts
            │       ├── modify-tags.ts
            │       ├── playground.ts
            │       ├── tests.ts
            │       └── tools.ts
```
