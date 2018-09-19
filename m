From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musl dynamic linked binary use glibc dynamic linker (not musl)
Date: Wed, 19 Sep 2018 10:51:51 +0000
Message-ID: <25178.c422754420@nixpkgs.nixlore.dev>
In-Reply-To: <25178@nixpkgs.nixlore.dev>
References: <25178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25178#issuecomment-422754420
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For readers passing by: You can now easily try musl-linked C programs with nix by using the `musl-gcc` wrapper that's available in nixpkgs `master` > `18.03` (e.g. using the commit pinned below):

```
$ NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/88ae8f7d.tar.gz nix-shell -p musl
[nix-shell:]$ musl-gcc myprogram.c -o myprogram
```

**EDIT: This is wrong**, see https://github.com/NixOS/nixpkgs/issues/25178#issuecomment-423003570 below for how to do it right.
