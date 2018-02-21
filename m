From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib, treewide: Add missing MIPS arches, and fix existing usage
Date: Wed, 21 Feb 2018 22:07:43 +0000
Message-ID: <35247.c367491587@nixpkgs.nixlore.dev>
In-Reply-To: <35247@nixpkgs.nixlore.dev>
References: <35247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35247#issuecomment-367491587
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you look at  `lib/systems/examples.nix`? I think the one that is there *should* be `mips32el`. Try 

```sh
nix-store -r /nix/store/jlfhcadzpjyls8y22v3l9f86j86lisxz-mips64el-unknown-linux-gnu-binutils-2.28
nix-store -r /nix/store/pcm4j6k546fprai1fghqyn93faa3mdgc-hello-2.10-mips64el-unknown-linux-gnu
/nix/store/jlfhcadzpjyls8y22v3l9f86j86lisxz-mips64el-unknown-linux-gnu-binutils-2.28/bin/mips64el-unknown-linux-gnu-readelf -a /nix/store/pcm4j6k546fprai1fghqyn93faa3mdgc-hello-2.10-mips64el-unknown-linux-gnu/bin/hello
/nix/store/jlfhcadzpjyls8y22v3l9f86j86lisxz-mips64el-unknown-linux-gnu-binutils-2.28/bin/mips64el-unknown-linux-gnu-ld --help
```
I see "32s" everywhere.
