From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: set CONFIG_SHELL to /bin/sh, fix retained reference to bootstrap
Date: Tue, 13 Feb 2018 11:40:34 +0000
Message-ID: <34916.c365242272@nixpkgs.nixlore.dev>
In-Reply-To: <34916@nixpkgs.nixlore.dev>
References: <34916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34916#issuecomment-365242272
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce
```
$ nix-store -qR $(nix-build -A xz.dev '<nixpkgs>')
/nix/store/z0b60y0khix9jb74ka56gw7b7n9s8awx-glibc-2.26-131
/nix/store/zsiv7x9m1bqnz0n554ckajgx5ck8i3kj-xz-5.2.3
/nix/store/f7jfl4ql2302g07r6hym9dgna2db7772-xz-5.2.3-bin
/nix/store/5dkhk20dcqilprqxdas5izwzz0l5a6ws-xz-5.2.3-dev

$ nix-store --version
nix-store (Nix) 1.12pre5788_e3013543
```
nixpkgs 2e4aded3669

I see no references to "bootstrap". Probably this only occurs for musl libc? I see similar fixes in nixpkgs though
https://github.com/NixOS/nixpkgs/commit/a9a3ed108472a987ba892162ce9ab4d24f383eff
