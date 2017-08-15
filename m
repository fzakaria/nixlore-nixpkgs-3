From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create a Cross Compiler for a Bare Bones Freestanding Program (Bootloader/OS)
Date: Tue, 15 Aug 2017 06:17:01 +0000
Message-ID: <28160.c322386079@nixpkgs.nixlore.dev>
In-Reply-To: <28160@nixpkgs.nixlore.dev>
References: <28160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28160#issuecomment-322386079
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did finally build the gcc cross compiler but outside of the nixpkgs infrastructure. This required using sources of its dependencies gmp mpfr libmpc that was brought in from the the `./contrib/download_prerequisites` script inside gcc source. I was hoping to be able to just use the nixpkgs provided gmp, mpfr, and libmpc, however it appears I was missing some flags that is meant to go to the configure script, either that or I don't understand nix-build vs nix-shell well enough (for example, what would $out be used inside nix-shell!?) My experiments are happening here: https://github.com/MatrixAI/Kernel-Experiments

This was A->A->B. I kind of see what you mean by A->B->C being not necessary, but hopefully that can also be made clear on the manual as well.

> Well, the parser needs to understand it, not merely accept it. Based on the LLVM, understanding would be adding a new field in thinggy.parsed.

What is `thingy.parsed`? Is that a field in the resulting attribute set after `elaborate`? I also meant if there would be potential pitfalls in the expressions for gcc and binutils that would prevent `i686-pc-none-elf` from working.
