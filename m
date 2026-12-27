From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt-libc: disable arm optimized fp
Date: Sun, 27 Dec 2026 19:36:59 +0000
Message-ID: <607760.c8128755708@nixpkgs.nixlore.dev>
In-Reply-To: <607760@nixpkgs.nixlore.dev>
References: <607760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607760#issuecomment-8128755708
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227193659.8FiJTrMVMtLOWZEiBrX6_iaTXXmEBKgCfeH7rXn2oVA@z>

FWIW, another option might be to use LLVM to compile.  I suspect this works only for cross-compilation as spelled, but it does work for me:

```diff
diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 0f7eac7fffdd..b21bf7973bc1 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -418,6 +418,8 @@ makeScopeWithSplicing' {
               overrideCC darwin.bootstrapStdenv buildLlvmPackages.clangWithLibcAndBasicRtAndLibcxx
             else if args.stdenv.hostPlatform.useLLVM or false then
               overrideCC args.stdenv buildLlvmPackages.clangWithLibcAndBasicRtAndLibcxx
+            else if args.stdenv.hostPlatform.isAarch32 or false then
+              overrideCC args.stdenv buildLlvmPackages.clangWithLibcAndBasicRtAndLibcxx
             else
               args.stdenv;
         in
```
