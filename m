From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update mate themes
Date: Mon, 13 Jun 2016 09:19:31 +0000
Message-ID: <16186.c225529572@nixpkgs.nixlore.dev>
In-Reply-To: <16186@nixpkgs.nixlore.dev>
References: <16186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16186#issuecomment-225529572
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like mate-common is missing the make install target, according to travis

@zimbatm It seems that travis is failing to find the `configure` script that is bundled in the distribution. Locally it works:

``` shell
$ nix-build --option build-use-chroot true -K -A mate.mate-common 2>&1 | tee /var/tmp/nix-build.log
these derivations will be built:
  /nix/store/knnlmfmkabq48n8bfl0n7cc2mgyxhwpv-mate-common-1.15.0.drv
building path(s) ‘/nix/store/8c576acnf5cfhpbxggs6b50f2pssvd4v-mate-common-1.15.0’
unpacking sources
unpacking source archive /nix/store/w9v5xn1iizrxacn6mdznqh964ipi5yrv-mate-common-1.15.0.tar.xz
source root is mate-common-1.15.0
setting SOURCE_DATE_EPOCH to timestamp 1465293205 of file mate-common-1.15.0/ChangeLog
patching sources
configuring
configure flags: --prefix=/nix/store/8c576acnf5cfhpbxggs6b50f2pssvd4v-mate-common-1.15.0  
checking for a BSD-compatible install... /nix/store/6m648r8w4qhqv8c33n09blp389bsvvx4-coreutils-8.25/bin/install -c
[...]
```

With travis it cannot find the `configure` script. Should be a travis issue, I think.
