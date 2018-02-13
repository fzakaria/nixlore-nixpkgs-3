From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: set CONFIG_SHELL to /bin/sh, fix retained reference to bootstrap
Date: Tue, 13 Feb 2018 12:07:28 +0000
Message-ID: <34916.c365248112@nixpkgs.nixlore.dev>
In-Reply-To: <34916@nixpkgs.nixlore.dev>
References: <34916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34916#issuecomment-365248112
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I've tried cached and local results:
```
$ nix-store -qR $(nix-build -A xz.bin '<nixpkgs>' --check 2>/dev/null)
/nix/store/z0b60y0khix9jb74ka56gw7b7n9s8awx-glibc-2.26-131
/nix/store/zsiv7x9m1bqnz0n554ckajgx5ck8i3kj-xz-5.2.3
/nix/store/f7jfl4ql2302g07r6hym9dgna2db7772-xz-5.2.3-bin
```
