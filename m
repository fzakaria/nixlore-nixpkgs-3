From: "eternaleye" <eternaleye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM-based cross compilation
Date: Thu, 15 Mar 2018 15:17:20 +0000
Message-ID: <36867.c373412553@nixpkgs.nixlore.dev>
In-Reply-To: <36867@nixpkgs.nixlore.dev>
References: <36867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36867#issuecomment-373412553
X-GitHub-Login: eternaleye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92: Um, to quote the article:

> This work has shown that the FUD surrounding using a new toolchain for the kernel is unfounded, Desaulniers said. It is working now, but there are a few asterisks. **Clang, the front end, can compile the kernel**, but the assembler and the linker from GNU Binutils are needed to complete the build process.

(emphasis mine)

Reducing the use of `gcc` down to using `gas` for the kernel (rather than the full stack for everything) is pretty big in its own right, and using binutils' `ld` will likely be needed in various cases for a while anyway as `lld` gets up to speed.

In addition, [this mail](https://lwn.net/Articles/739167/) from one month later claims that the `gas` requirement boils down to [this bug](https://bugs.llvm.org/show_bug.cgi?id=24487) affecting x86, and works on other architectures (such as arm64).

Further improvement has likely occurred in the four months since then.
