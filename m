From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.cvxopt: fix transient test failure
Date: Fri, 06 Jul 2018 17:05:20 +0000
Message-ID: <42918.c403092555@nixpkgs.nixlore.dev>
In-Reply-To: <42918@nixpkgs.nixlore.dev>
References: <42918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42918#issuecomment-403092555
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42918&attempt_id=e6998050-7c83-4681-a8e3-c17df460bb48)

Attempted: python2.pkgs.cvxopt

Partial log (click to expand)
```
../configure: line 484: can't create lib/Makefile: nonexistent directory
../configure: line 485: can't create lib/Makefile: nonexistent directory
../configure: line 541: can't create lib/Makefile: nonexistent directory
DONE configure
/nix/store/s7p3hkplihq7g4njaq1gn77id2bn2aqm-stdenv-linux/setup: line 100: include/atlas_cacheedge.h: No such file or directory
builder for '/nix/store/c20djyii5jdq1w4f1jpgdk9k3j4m8xqp-atlas-3.10.3.drv' failed with exit code 1
cannot build derivation '/nix/store/h3lgi4hksrh02pc4w5p1fbmdjvg526bf-liblapack-3.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/05x5jqq31ym7faj6xipp5qc52l2xb1v2-openblas-liblapack-join.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fq8ngn4nr4hr88bylcl37bq168wds13h-python2.7-cvxopt-1.2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fq8ngn4nr4hr88bylcl37bq168wds13h-python2.7-cvxopt-1.2.0.drv' failed
```
