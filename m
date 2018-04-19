From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross-compiling LLVM fails because llvm-tblgen must be run.
Date: Thu, 19 Apr 2018 19:05:31 +0000
Message-ID: <39170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39170
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Cross-compiling LLVM for aarch64 like so(with nixpkgs HEAD):

```
$ nix-build -E "with import ./default.nix {crossSystem = (import ./lib).systems.examples.aarch64-multiplatform;}; llvmPackages.llvm"
```

Eventually fails with

```
/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash: ../../../bin/llvm-tblgen: cannot execute binary file: Exec format error
```

Seems we need to use the host's`llvm-tblgen` when cross compiling.


### Steps to reproduce

`nix-build -E "with import ./default.nix {crossSystem = (import ./lib).systems.examples.aarch64-multiplatform;}; llvmPackages.llvm"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39170
