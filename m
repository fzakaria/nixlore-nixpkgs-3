From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple lib output directories for llvm package
Date: Fri, 29 Dec 2017 20:04:21 +0000
Message-ID: <33127.c354494245@nixpkgs.nixlore.dev>
In-Reply-To: <33127@nixpkgs.nixlore.dev>
References: <33127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33127#issuecomment-354494245
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If nothing else, patching the right path into the build system usually fixes this sort of thing.

I already found a workaround but patching something is not a fix but a workaround. I created this issue to find the correct fix for it.

The LLVM_LIBRARY_DIRS variable is set at https://github.com/ldc-developers/ldc/blob/fee540900b215a0e7ff5e7c3e01fc31a10044470/cmake/Modules/FindLLVM.cmake#L127 .
Uncommenting that line and setting the var manually makes it work and it does so since the beginning of the month.

> This flag doesn't seem to exist before LLVM 4, not sure if that's a deal-breaker for upstream LDC or not (your thread seems to be using LLVM 5 so hopefully not).

LDC works with various versions of LLVM.

As you can see I am not searching for another workaround but for a proper solution and even though they comment about the hackish way they are using to find the path, I don't see why llvm-config --libdir should not return the correct path.
I highly doubt that this call should return a path were only dynamic libs are stored. Instead I think everything should be in the very same directory.

http://llvm.org/docs/CommandGuide/llvm-config.html says: _Print the installation directory for LLVM libraries._
And if this is working for all other distributions it shows that llvm-config --libdir isn't working properly on NixOS I would conclude.
