From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create a Cross Compiler for a Bare Bones Freestanding Program (Bootloader/OS)
Date: Sun, 13 Aug 2017 09:04:31 +0000
Message-ID: <28160.c322030539@nixpkgs.nixlore.dev>
In-Reply-To: <28160@nixpkgs.nixlore.dev>
References: <28160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28160#issuecomment-322030539
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you have any suggestions on how I could make the docs clearer, I'd love to hear them!

Examples for common use cases would be good. Kind of like. If I want to build on A, run on B, targeting C, how would I write a shell.nix/default.nix to do such a thing. Cross system specifications basically. Currently I only learned about the format of `crossSystem` when looking into `lib/systems/default.nix`.

I would like the simple specification of `i686-pc-none-elf` to work. Is the main issue right now just the parsing of this specification? If I were to look into fixing this, would there be other incompatibilities such as the current way gcc/binutils.. etc are specified that would prevent me from creating a freestanding executable?

> See https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/cross/default.nix. This adds two additional bootstrapping stages, the first of which changes just the target platform, and the second of which also changes the host platform.

I see, so this means basically either I build and run on the same A, while targeting B, or I build on A, while running on B targeting B. Is there no use case for building on A, running on B and targeting C?

In the mean time, I've been trying to just build the cross compilers directly using `nix-build`, and while cross binutils worked great, cross gcc failed with the same errors occurring here: https://github.com/NixOS/nixpkgs/issues/27889 This happened with gcc 5 and gcc 4.9.
