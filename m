From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.174 -> 0.175
Date: Wed, 21 Nov 2018 23:43:23 +0000
Message-ID: <50797.c440851661@nixpkgs.nixlore.dev>
In-Reply-To: <50797@nixpkgs.nixlore.dev>
References: <50797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50797#issuecomment-440851661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50797&attempt_id=f869d2ac-c5da-4d70-940e-519fb3cbf4a1)

Attempted: linuxPackages_4_14.bpftrace

Partial log (click to expand)
```
/build/clang/lib/CodeGen/TargetInfo.cpp: In member function 'virtual void {anonymous}::WindowsARMTargetCodeGenInfo::setTargetAttributes(const clang::Decl*, llvm::GlobalValue*, clang::CodeGen::CodeGenModule&) const':
/build/clang/lib/CodeGen/TargetInfo.cpp:5480:17: warning: 'Kind' may be used uninitialized in this function [-Wmaybe-uninitialized]
[ 76%] Linking CXX static library ../../../../lib/libclangTidyReadabilityModule.a
[ 76%] Built target clangTidyReadabilityModule
[ 76%] Linking CXX static library ../libclangCodeGen.a
[ 76%] Built target clangCodeGen
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/hx2if91c2p7ffg3vx0z2a8fx8z2wv8fc-clang-5.0.2.drv' failed with exit code 2
cannot build derivation '/nix/store/bvqc25lamd70wxw2yhm1n5gq8cpp77sm-bpftrace-unstable-2018-10-27.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bvqc25lamd70wxw2yhm1n5gq8cpp77sm-bpftrace-unstable-2018-10-27.drv' failed
```
