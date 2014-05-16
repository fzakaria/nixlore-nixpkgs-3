From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim won't build on OSX
Date: Fri, 16 May 2014 16:44:51 +0000
Message-ID: <2667.c43353153@nixpkgs.nixlore.dev>
In-Reply-To: <2667@nixpkgs.nixlore.dev>
References: <2667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2667#issuecomment-43353153
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missed earlier: when I try to build vim on a clean machine, it wants an entirely new stdenv:

```
installing `vim-7.4.131'
these derivations will be built:
  /nix/store/057m9zjz3n3cqmf5p9rvbn5z0dax8hnf-libarchive-3.1.2.tar.gz.drv
  /nix/store/28ilql23rrrhyd4lmapriwj6g1xngzhh-cfe-3.3.src.tar.gz.drv
  /nix/store/3mmqf9898ckw2v9mmgmdrhplkvl297l4-clang-wrapper-3.3.drv
  /nix/store/4p9wwgnk1mixgaghkq5mrbz246ji5w9a-sharutils-4.11.1.drv
  /nix/store/mzgmn9y3jxpccki7bl4wll6c2v95a0gv-vim-7.4.131.drv
  /nix/store/p427aa9sfcm55jywsxfiy59bbn9qqzh1-hg-archive.drv
  /nix/store/p4z0zsmqs4sdmdsng8dnajh7knbkk9sn-cmake-2.8.12.2.drv
  /nix/store/pwvfy8wxs38gwrg174l5xj8664wm39df-cmake-2.8.12.2.tar.gz.drv
  /nix/store/q9lm3xkawijwgcsrg86rr81s77gsv20l-llvm-3.3.drv
  /nix/store/rl8swww242q8l5y8cqnjq3adzznk03w5-libarchive-3.1.2.drv
  /nix/store/sbplkk200jhbnpd7rck19bf8vs60rqyw-llvm-3.3.src.tar.gz.drv
  /nix/store/smvh55df8cq6gynv5hw2p4xcm0qf1rfq-clang-wrapper-wrapper-3.3.drv
  /nix/store/wm9ylbada4blhz5c0775a3xxclszvbcl-stdenv.drv
  /nix/store/xpqqii2wp5svq5pwksw24y9ard5dkwxx-clang-3.3.drv
  /nix/store/yjn8jcd8mv2plxdwmwnn3vwcaafjbknq-sharutils-4.11.1.tar.bz2.drv
```

which seems to be wrapping the clang present on OSX. Any idea why this would be happening? I (obviously) already have a stdenv installed, and my nix experience is not sufficient to determine why it would try to install another if it only depends on "stdenv".
