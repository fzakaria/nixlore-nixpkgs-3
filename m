From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Create a Cross Compiler for a Bare Bones Freestanding Program (Bootloader/OS)
Date: Fri, 11 Aug 2017 14:20:17 +0000
Message-ID: <28160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28160
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hey @Ericson2314 I've been following your work on `lib.systems`, and I looked up the http://wiki.osdev.org/GCC_Cross-Compiler tutorial, and I found that the basic target of `i686-elf` or `i686-pc-none-elf` doesn't seem supported by NixOS at the moment.

The error message is simply: `error: Unknown ABI: elf`.

The main issue here is that `lib.systems.elaborate` cannot parse the bare bones target. And from looking at the nix expressions for gcc and binutils, it appears that bare bones target hasn't been considered.

What are your thoughts on this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28160
