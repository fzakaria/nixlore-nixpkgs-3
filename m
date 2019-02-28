From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: Install npm manpages
Date: Thu, 28 Feb 2019 14:57:43 +0000
Message-ID: <56226.rc261232261@nixpkgs.nixlore.dev>
In-Reply-To: <56226.rc259598713@nixpkgs.nixlore.dev>
References: <56226@nixpkgs.nixlore.dev> <56226.rc259598713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56226#discussion_r261232261
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -97,6 +97,12 @@ in
>        ${optionalString enableNpm ''
>          mkdir -p $out/share/bash-completion/completions/
>          $out/bin/npm completion > $out/share/bash-completion/completions/npm
> +        for dir in "$out/lib/node_modules/npm/man/"*; do

unfortunately is not going to work, because node ships `node(1)` manpage
```
$ exa -T result/share/man
result/share/man
└── man1
   └── node.1.gz
```
and with this PR I want to add the npm remaining manpages from npm
```
$ exa -T result/share/man
result/share/man
├── man1
│  ├── node.1.gz
│  ├── npm-access.1 -> ../../../lib/node_modules/npm/man/man1/npm-access.1
|  ⋮
│  ├── npm.1 -> ../../../lib/node_modules/npm/man/man1/npm.1
│  └── npx.1 -> ../../../lib/node_modules/npm/man/man1/npx.1
├── man5
│  ├── npm-folders.5 -> ../../../lib/node_modules/npm/man/man5/npm-folders.5
|  ⋮
│  └── package.json.5 -> ../../../lib/node_modules/npm/man/man5/package.json.5
└── man7
   ├── npm-coding-style.7 -> ../../../lib/node_modules/npm/man/man7/npm-coding-style.7
   ⋮
   ├── removing-npm.7 -> ../../../lib/node_modules/npm/man/man7/removing-npm.7
   └── semver.7 -> ../../../lib/node_modules/npm/man/man7/semver.7

```
