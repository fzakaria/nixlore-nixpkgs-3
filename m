From: "stephane-rolland" <stephane-rolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Thu, 30 May 2019 15:07:07 +0000
Message-ID: <29661.c497363510@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-497363510
X-GitHub-Login: stephane-rolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the proposed solution does not seem to work for me.

First, for some reasons beyond my knowledge of nix language, with `nix-build`, I need to modify the `cling.nix` file you proposed: The first line I have to change it to `with import <nixpkgs> {};`

Then, although the build seem to succeed, when I  launch `$ cling`, I get a warning at startup and a segmentation fault when running code:

> ./result/bin/cling
> ```
> In file included from input_line_1:1:
> In file included from /nix/store/gfbrmbcswqnm7r8y9jx5v6wf2zjyzhhk-gcc-7.3.0/lib/gcc/x86_64-unknown-linux-gnu/7.3.0/../../../../include/c++/7.3.0/new:39:
> In file included from /nix/store/gfbrmbcswqnm7r8y9jx5v6wf2zjyzhhk-gcc-7.3.0/lib/gcc/x86_64-unknown-linux-gnu/7.3.0/../../../../include/c++/7.3.0/x86_64-unknown-linux-gnu/bits/c++config.h:533:
> /nix/store/gfbrmbcswqnm7r8y9jx5v6wf2zjyzhhk-gcc-7.3.0/lib/gcc/x86_64-unknown-linux-gnu/7.3.0/../../../../include/c++/7.3.0/x86_64-unknown-linux-gnu/bits/os_defines.h:39:10: fatal error: 'features.h' file not found
> #include <features.h>
> ^~~~~~~~~~~~
> 
> ****************** CLING ******************
> * Type C++ code and press enter to run it *
> *             Type .q to exit             *
> *******************************************
> [cling]$ int i=4;
> [cling]$ i
> #0 0x0000000000ae4c7a llvm::sys::PrintStackTrace(llvm::raw_ostream&) (./result/bin/cling+0xae4c7a)
> #1 0x0000000000ae2b46 llvm::sys::RunSignalHandlers() (./result/bin/cling+0xae2b46)
> #2 0x0000000000ae2c8c SignalHandler(int) (./result/bin/cling+0xae2c8c)
> #3 0x00007f8350df8c50 __restore_rt (/nix/store/7gx4kiv5m0i7d7qkixq2cwzbr10lvxwc-glibc-2.27/lib/libc.so.6+0x34c50)
> #4 0x0000000003425730 clang::Sema::LookupQualifiedName(clang::LookupResult&, clang::DeclContext*, bool) [clone .part.1035] (./result/bin/cling+0x3425730)
> #5 0x0000000000a764d0 cling::ValueExtractionSynthesizer::FindAndCacheRuntimeDecls() (./result/bin/cling+0xa764d0)
> #6 0x0000000000a775f5 cling::ValueExtractionSynthesizer::SynthesizeSVRInit(clang::Expr*) (./result/bin/cling+0xa775f5)
> #7 0x0000000000a7811a cling::ValueExtractionSynthesizer::Transform(clang::Decl*) (./result/bin/cling+0xa7811a)
> #8 0x00000000009ee6d6 cling::DeclCollector::TransformDecl(clang::Decl*) const (./result/bin/cling+0x9ee6d6)
> #9 0x00000000009ee7cf cling::DeclCollector::Transform(clang::DeclGroupRef&) (./result/bin/cling+0x9ee7cf)
> #10 0x00000000009ee981 cling::DeclCollector::HandleTopLevelDecl(clang::DeclGroupRef) (./result/bin/cling+0x9ee981)
> #11 0x0000000000a422ac cling::IncrementalParser::ParseInternal(llvm::StringRef) (./result/bin/cling+0xa422ac)
> #12 0x0000000000a4531c cling::IncrementalParser::Compile(llvm::StringRef, cling::CompilationOptions const&) (./result/bin/cling+0xa4531c)
> #13 0x0000000000a4a61e cling::Interpreter::EvaluateInternal(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, cling::CompilationOptions, cling::Value*, cling::Transaction**, unsigned long) (./result/bin/cling+0xa4a61e)
> #14 0x0000000000a4af57 cling::Interpreter::process(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, cling::Value*, cling::Transaction**, bool) (./result/bin/cling+0xa4af57)
> #15 0x0000000000a939dd cling::MetaProcessor::process(llvm::StringRef, cling::Interpreter::CompilationResult&, cling::Value*, bool) (./result/bin/cling+0xa939dd)
> #16 0x0000000000b0f507 cling::UserInterface::runInteractively(bool) (./result/bin/cling+0xb0f507)
> #17 0x0000000000923189 main (./result/bin/cling+0x923189)
> #18 0x00007f8350de5b8e __libc_start_main (/nix/store/7gx4kiv5m0i7d7qkixq2cwzbr10lvxwc-glibc-2.27/lib/libc.so.6+0x21b8e)
> #19 0x000000000099683a _start (./result/bin/cling+0x99683a)
> Stack dump:
> 0.      Program arguments: ./result/bin/cling
> Segmentation fault
> ```
I get the same kind of access violations when launching the Hello World example you used.
 `./cling '#include <stdio.h>' 'printf("Hello World!\n")'`.

When looking at the warning, it says it lacks the file `<features.h>` for including.

In my nix-store I do have this file, I am currently assuming it is the `glibc-dev/include/features.h` that is not reachable
```
./97mn9nbanzl8dm4gqza2d0jnzgi4zxj4-glibc-2.25-dev/include/features.h
./r2q001drj14szknyhvpq923f0v1m4sqa-wxwidgets-3.0.4/include/wx-3.0/wx/features.h
./f3l058q0zvnzr7nvl0jj789pyvljqadw-glibc-2.27-dev/include/features.h
./gfbrmbcswqnm7r8y9jx5v6wf2zjyzhhk-gcc-7.3.0/include/c++/7.3.0/parallel/features.h
```
Additional info in my next message.
