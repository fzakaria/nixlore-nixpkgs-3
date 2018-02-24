From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: patch broken go version check
Date: Sat, 24 Feb 2018 01:35:14 +0000
Message-ID: <35425.c368185794@nixpkgs.nixlore.dev>
In-Reply-To: <35425@nixpkgs.nixlore.dev>
References: <35425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35425#issuecomment-368185794
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35425&attempt_id=aa861272-220f-4aab-a116-45d2a3952a9d)

Partial log (click to expand)
```
!!! [0224 00:37:23]  1: hack/make-rules/build.sh:27 kube::golang::build_binaries(...)
make: *** [Makefile:92: all] Error 1
make: Leaving directory '/private/tmp/nix-build-kubernetes-1.9.1.drv-0/source'
!!! Error in ./hack/generate-docs.sh:36
  Error in ./hack/generate-docs.sh:36. 'make SHELL=/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash -C "${KUBE_ROOT}" WHAT="${BINS[*]}"' exited with status 2
Call stack:
  1: ./hack/generate-docs.sh:36 main(...)
Exiting with status 1
builder for '/nix/store/kvn0wzs4qjcdyj591gd7k9yr9gldzpmi-kubernetes-1.9.1.drv' failed with exit code 1
error: build of '/nix/store/kvn0wzs4qjcdyj591gd7k9yr9gldzpmi-kubernetes-1.9.1.drv' failed
```
