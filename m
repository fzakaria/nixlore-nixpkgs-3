From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Thu, 11 Jul 2019 01:16:04 +0000
Message-ID: <64319.c510287688@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-510287688
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a quick and dirty attempt at this, but it doesn't seem to work immediately. Here's what I have so far:

https://gist.github.com/thomasjm/c8495e1edb71a27f9b8c2dbf9daf59a1

* I tried overriding `src` on `llvm_5` like you suggested @veprbl but couldn't make it work. Looking at the way `src` is defined in a `let` expression in `pkgs/development/compilers/llvm/5/llvm.nix` and then accessed in the derivation I suspect it's not possible. So instead I just built LLVM and Clang the way I've been doing previously.
* In the Gist above, LLVM and Clang build successfully. But the Cling build fails with CMake warnings and Linker errors. For example:

```
/nix_frozen/store/488w9js8yxib0r1618qdcwr7r5vaq3sr-binutils-2.31.1/bin/ld: /nix_frozen/store/92il0hgq75si605yyy043xkd5wm0k8wf-clang-cling-patched-unstable-2018-11-20/lib/libclangCodeGen.a(CGBuiltin.cpp.o): in function `clang::CodeGen::CodeGenFunction::EmitBuiltinExpr(clang::FunctionDecl const*, unsigned int, clang::CallExpr const*, clang
::CodeGen::ReturnValueSlot)':
(.text._ZN5clang7CodeGen15CodeGenFunction15EmitBuiltinExprEPKNS_12FunctionDeclEjPKNS_8CallExprENS0_15ReturnValueSlotE+0x3b3b): undefined reference to `clang::analyze_os_log::computeOSLogBufferLayout(clang::ASTContext&, clang::CallExpr const*, clang::analyze_os_log::OSLogBufferLayout&)'
```

Maybe a Cling developer could fix this up but it's not clear to me how to proceed. Any suggestions @Axel-Naumann ?

On the other hand, what about the wrapper derivation idea I mentioned above? It would be easy and satisfy all our requirements except for caching the LLVM and Clang builds.
