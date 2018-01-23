From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Tue, 23 Jan 2018 09:40:05 +0000
Message-ID: <31263.c359734119@nixpkgs.nixlore.dev>
In-Reply-To: <31263@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-359734119
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Executables themselves might not, but apps that download those executables can and do checksum contents to verify file integrity. Steam does that. If you repair game data inside Steam interface, this patch will be reverted and you'll be notified about corrupted game data.

1) I'm sure you can hack over it by messing with the place where Steam stores checksums.

2) I think Steam should just provide the OS-specific hook for this. I would report this conversation as a bug to Valve to see what they would propose.

> These are private to Nix. Only Nix-aware tools ever override it, unless environment is completely wiped.

Right, till some closed-source tools starts using them.

> The only other viable solution is to make `LD_LIBRARY_PATH` append only

Wow, that is another crazy idea I haven't though of. To be honest, I like it more than the `NIX_*` thing because only Steam would need to be run in such a crazy shell.

But I see another viable solution.

First, a question. Do you already patch games that ask for `/lib/ld-linux.so` in their ELF header or do you run them in a chroot?

* If you patch, then you could patch some more, as noted above.

* If you chroot I propose you simply add a flag to glibc that disables the disabling of `/usr/lib` lookup in `ld` and run Steam games in a Debian-like chroot with that `ld`.

As a bonus, you could then support running executables compiled for other distros on NixOS.
