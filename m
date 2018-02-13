From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: set CONFIG_SHELL to /bin/sh, fix retained reference to bootstrap
Date: Tue, 13 Feb 2018 12:27:32 +0000
Message-ID: <34916.c365252434@nixpkgs.nixlore.dev>
In-Reply-To: <34916@nixpkgs.nixlore.dev>
References: <34916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34916#issuecomment-365252434
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, another attempt to reproduce this. You should see  same result running locally, otherwise something impure is happening (well yes, `master` is impure...)
```
$ nix-shell -I nixpkgs=https://github.com/nixos/nixpkgs/archive/master.tar.gz -p nixUnstable --run '
    nix-store -qR $(nix-build -A xz.bin -I nixpkgs=https://github.com/nixos/nixpkgs/archive/master.tar.gz "<nixpkgs>" --option sandbox true --check 2>/dev/null)
  '
/nix/store/4h0allsz28x9mdirzb4wv51algacxzr7-glibc-2.26-131
/nix/store/p8q89pf7xxy5n6j39sjsxryzy38yv2gd-xz-5.2.3
/nix/store/khh0hwhrzpmjb5fijxrcm0s1iapkl9jg-xz-5.2.3-bin
```
My NixOS is 18.03.pre.e860b65, not quite master though.

Which nixos commits are you talking about?
