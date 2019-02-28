From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow using LLVM for cross compilation toolchain
Date: Thu, 28 Feb 2019 03:18:24 +0000
Message-ID: <55750.c468121531@nixpkgs.nixlore.dev>
In-Reply-To: <55750@nixpkgs.nixlore.dev>
References: <55750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55750#issuecomment-468121531
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR seems to have broken compiler-rt on x86_64 (which breaks stuff like chromium). https://hydra.nixos.org/eval/1507125

```
$ nix-shell -p llvmPackages_latest.compiler-rt
...
CMake Error at cmake/base-config-ix.cmake:153 (add_default_target_arch):
  add_default_target_arch Macro invoked with incorrect arguments for macro
  named: add_default_target_arch
Call Stack (most recent call first):
  cmake/config-ix.cmake:140 (test_targets)
  CMakeLists.txt:168 (include)
```
