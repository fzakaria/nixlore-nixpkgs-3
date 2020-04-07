From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] LLVM: Always pass host/target info to compiler-rt/libstdcxxClang
Date: Tue, 07 Apr 2020 01:01:33 +0000
Message-ID: <84531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84531
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here, for LLVM 5-10, information about the host platform is always passed to compiler-rt's build system (even if `stdenv.hostPlatform.useLLVM` isn't set) and to clang as `-target` and compiler-rt flags in libstdcxxClang's CC wrapper. These fixes allow `llvmPackages_*.stdenv` to be used for cross builds and fixes https://github.com/NixOS/nixpkgs/issues/40934

I'd appreciate review from @LnL7 and @ElvishJerricco, who I know have poked at this stuff before, as well as anyone else familiar with the cross build machinery.

I wasn't able to figure out how the clang-wrapper gets crtbegin.o, etc. in the _non cross_ case, so there's a good chance these flags should be added somewhere else.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84531
base-commit: c609c5ab9f1195641f7f1e90f5c1bf6659cbb4a6
