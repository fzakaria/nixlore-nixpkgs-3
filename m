From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS cross-compile support
Date: Sat, 29 Nov 2014 16:17:16 +0000
Message-ID: <4963.c64956636@nixpkgs.nixlore.dev>
In-Reply-To: <4963@nixpkgs.nixlore.dev>
References: <4963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4963#issuecomment-64956636
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the `.nativeDrv` and the `.crossDrv`, the reason was mainly to provide an integrated way to manage cross compilation without having to rewrite every expression.  At the time @viric thought of making another tree of packages, which in-fine might have been better for knowing which packages are safe to cross-compile or not.

I also concur on the idea that cross compilation is a bad idea as it is poorly handled in many projects.  Cross-compiling firefox would be a hell, because of all its dependencies.  I still have made it for the SpiderMonkey back in 2012, but this was not easy to express it in Nix expression, and to get hydra understand that I wanted to build the project on one computer and getting it checked on an ARM board slave.

Cross-compiling is still needed, at least for building the bootstrap tools.  I would love to have a NixOS profile which is _only_ build on top of statically (cross-)compiled "busybox, uClibc, linux, binutils, gcc, make, bash" (slide 108) binaries.

One of the major thing about doing so, implies that we could make an /emulated-target/ system, which fetch everything locally, and use qemu as a chroot environment, where everything is copied in the disk image instead of being mounted, and copied back once finished.  Doing so, would give us the ability to compile natively packages such as Nix.

Then with this first stage of packages, we can make a complete build including a compiled version of Nix, which can leave with its own nix store in the VM, and accept remote connections for building packages.
- stage 1: cross-compiled bootstrap image bootable from Qemu.
- stage 2: Use the bootstrap image as a chroot environment, to build an independent system image.
- final: Build natively (emulated or not)

The biggest advantage I see with such system, is that we minimize the number of packages to cross-compile for compiling natively on another architecture.

The 2 stages being extremely interesting as it effectively give us a comparable environment.  Which means that we can effectively make a binary cache for another architecture, without referring to any cross-compilation.
