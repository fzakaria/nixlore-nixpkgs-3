From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: fix cross compiling for v4, v5, v6.
Date: Thu, 17 May 2018 01:33:34 +0000
Message-ID: <40604.c389716492@nixpkgs.nixlore.dev>
In-Reply-To: <40604@nixpkgs.nixlore.dev>
References: <40604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40604#issuecomment-389716492
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "right" cmake way to go is to use a toolchain file and configure multiple times, or something.
https://gitlab.kitware.com/cmake/community/wikis/doc/cmake/CrossCompiling
Also it's mentioned in our cmake setup-hook IIRC.

Anyway I'm not sure if that's "worth" the effort to rework-- or perhaps not something I can "own" through to completion so I don't want to propose it.
As an alternative we can use LLVM's cross compilation support that uses cmake and toolchain files...
....
Not particularly well documented, unfortunately, and the platforms that they care about (Android/iOS/Win) also have pervasive changes in their build system to handle them-- which compounds with lack of documentation (since if you use those you shouldn't need to do much) and is a bit discouraging.  Or was when I started looking into this.

Here's a messy branch that tries to do things "properly", and successfully configures LLVM so that tablegen is built "native"  automagically, with deps and such.  Be warned this is a POC but hopefully demonstrates the idea enough for us to investigate going this way--as it's what cmake and LLVM both encourage folks to do.   And maybe when we're done we can upstream some documentation about what we learned :P.

Here's a tagged version:
https://github.com/dtzWill/nixpkgs/releases/tag/llvm-cross%2Fmessy-but-builds

This generates a basic toolchain file for the cross-compilation, although I believe that might not be needed... I just started with that since it's what cmake pushes for this :D.
Instead of managing the build trees ourselves (one for native, another for cross that imports the native one?) LLVM automates this and provides an undocumented but very useful little bit of plumbing: `CROSS_TOOLCHAIN_FLAGS_NATIVE`  which lets us specify a collection of cmake flags for building things natively--so I use this to set `CMAKE_CXX_COMPILER` etc....

Alright I'm a bit burned on this, sorry, I realize this isn't the best explanation.  But hopefully will be wonderful once cleaned up and such.  FWIW clang has some support for the same, although not 100% how well-supported it'll be combinng building clang separately AND cross-compiling.

As an aside, in my cmake readings it appears it has some automagical goodness for taking advantage of clang's multi-target abilities -- which might be rather useful for us as part of  #36867 and related.

--------

... although what you have here I think works for LLVM at least.  Apologies for dumping my POC on your PR O:).  I mean well, we've long been talking about trying to do this more "properly".
