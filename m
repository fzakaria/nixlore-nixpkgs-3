From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [linux-hardened] RANDSTRUCT can't be enabled, issues with out of tree modules
Date: Tue, 08 Jan 2019 13:13:28 +0000
Message-ID: <53592.c452293525@nixpkgs.nixlore.dev>
In-Reply-To: <53592@nixpkgs.nixlore.dev>
References: <53592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53592#issuecomment-452293525
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The seed is already being carried over:

```
[nix-shell:/tmp/source/src]$ cat /nix/store/78r80qai3vy34ljhnic6p5yrg60hvs0x-linux-4.20-dev/lib/modules/4.20.0/build/scripts/gcc-plugins/randomize_layout_seed.h 
const char *randstruct_seed = "0c7d0bf9e833da5133ea89a8ccc859a297256f3ef4d8d96861fb07e2fb561942";
```

The problem is that since it's being randomly generated during kernel build time, two kernels with the same derivation hash can end up with two different seeds. Not only is this fundamentaly broken, but that means that all out-of-tree module builds are then "contaminated" by the same non-reproducibility problem: two modules with the same derivation hash ended up being built with two different RANDSTRUCT seeds, causing them to be incompatible with other kernel builds.

I think the only way this can be solved is by having a fixed seed part of the kernel derivation. I'm a complete Nix noob so I'd love to be proven wrong though!
