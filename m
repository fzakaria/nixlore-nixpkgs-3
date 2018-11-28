From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get rid of bootstrap-tools for compatible architectures
Date: Wed, 28 Nov 2018 20:12:13 +0000
Message-ID: <51185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51185
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We provide a lot of bootstrap tools for linux: https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/linux/default.nix#L11-L26

The full list for glibc is:

- "i686-linux"
- "x86_64-linux"
- "armv5tel-linux"
- "armv6l-linux"
- "armv7l-linux"
- "aarch64-linux"
- "mipsel-linux"
- "powerpc64le-linux"

But some of these are compatible architectures! We should only need to provide bootstrap tools for families of architectures. Because bootstrap-tools are guaranteed to not leak into the stdenv, this should not cost us anything. This can help reduce the maintenence costs of supporting bootstrap tools.

As a proposed alternative, we can provide bootstrapping tools for:

- x86 (supporting all the way back to i486, glibc & musl don't support i386 anymore)
- x86_64 (needed for things like WSL that don't support 32-bit)
- aarch32 (supporting back to armv5, little endian)
- aarch64 (some CPUs don't support 32-bit mode, little endian)
- mips (32-bit, big endian)
- powerpc (32-bit, big endian)

Hopefully with this approach, we can support even more platforms. Potential new architectures could include:

- alpha
- sparc
- riscv?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51185
