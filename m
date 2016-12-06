From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] llvm 3.9: Download and build Polly
Date: Tue, 06 Dec 2016 12:09:25 +0000
Message-ID: <20941.c265134778@nixpkgs.nixlore.dev>
In-Reply-To: <20941@nixpkgs.nixlore.dev>
References: <20941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20941#issuecomment-265134778
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I get this error:
```bash
CMakeFiles/clang.dir/cc1_main.cpp.o: 
In function `cc1_main(llvm::ArrayRef<char const*>, char const*, void*)': cc1_main.cpp:
(.text._Z8cc1_mainN4llvm8ArrayRefIPKcEES2_Pv+0x35b): undefined reference to `polly::initializePollyPasses(llvm::PassRegistry&)'
collect2: error: ld returned 1 exit status
```
From what it appears, polly appears to be built in llvm.nix, but then it doesn't appear to be passed onto clang.nix?

I think clang may need to be patched to link the previously-created-in-llvm.nix polly.so that lives in the nix store, to avoid having to build polly a second time.
