From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: 1.1.21 -> 1.1.22
Date: Wed, 01 May 2019 01:16:28 +0000
Message-ID: <59417.c488169354@nixpkgs.nixlore.dev>
In-Reply-To: <59417@nixpkgs.nixlore.dev>
References: <59417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59417#issuecomment-488169354
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this error from the update:
```
/nix/store/rw0x0lq40ai06v9sqnm4z59qm140ayac-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld:INSTALL: file format not recognized; treating as linker script
/nix/store/rw0x0lq40ai06v9sqnm4z59qm140ayac-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld:INSTALL:2: syntax error
collect2: error: ld returned 1 exit status
```
This is from:
```
$ nix build -f '<nixpkgs>' pkgsStatic.busybox
