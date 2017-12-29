From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple lib output directories for llvm package
Date: Fri, 29 Dec 2017 19:19:42 +0000
Message-ID: <33127.c354489112@nixpkgs.nixlore.dev>
In-Reply-To: <33127@nixpkgs.nixlore.dev>
References: <33127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33127#issuecomment-354489112
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If nothing else, patching the right path into the build system usually fixes this sort of thing.

That said, in this case I think LDC build system is relying on things it shouldn't (as they indicate in the comments surrounding the relevant code):

https://github.com/ldc-developers/ldc/blob/fee540900b215a0e7ff5e7c3e01fc31a10044470/runtime/jit-rt/DefineBuildJitRT.cmake#L39

As they say, what they're doing is a bit of a hack.  One that probably works everywhere except on Nix O:).

Poking at my local `llvm-config` there's a `--cmakedir` flag that does the right thing:

```
$ nix run nixpkgs.llvm_5 -c llvm-config --cmakedir  
[2 copied (235.3 MiB), 36.7 MiB DL]
/nix/store/cyaf1alnissbivaf2i890f5bmxv9pvwz-llvm-5.0.0/lib/cmake/llvm
$ nix run nixpkgs.llvm_5 -c llvm-config --libdir
/nix/store/8d8bc6w5lks1hy5irg5855q8z7jkh0g7-llvm-5.0.0-lib/lib
```

This flag doesn't seem to exist before LLVM 4, not sure if that's a deal-breaker for upstream LDC or not (your thread seems to be using LLVM 5 so hopefully not).

There's a corresponding variable in `LLVMConfig.cmake` (which sets `LLVM_LIBRARY_DIRS`) that corresponds to this: `LLVM_CMAKE_DIR`.

I'm not sure how they're getting the `LLVM_LIBRARY_DIRS` variable but one of these two values should work instead of the current approach.

(If they are getting `LLVM_LIBRARY_DIRS` from `LLVMConfig.cmake` somehow, they can get `LLVM_CMAKE_DIR` as well; if instead they are setting it themselves by reading `llvm-config` output they can use the correct flag to get the proper path)
