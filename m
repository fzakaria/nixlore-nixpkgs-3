From: "JojOatXGME" <JojOatXGME@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [wip] nixos/lsb.nix: init
Date: Sat, 17 Jul 2021 21:45:27 +0000
Message-ID: <78798.c881963830@nixpkgs.nixlore.dev>
In-Reply-To: <78798@nixpkgs.nixlore.dev>
References: <78798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78798#issuecomment-881963830
X-GitHub-Login: JojOatXGME
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just made some research to find possible solutions for NixOS/nix-idea#30. I have to say that I am not quite satisfied with the argumentation for reverting `config.environment.ld-linux` (26aba55951a). I think there is one question: Do we want to allow executables to work if they are build outside Nix? If the answer is “no”, we should remove `bin/sh` and `/usr/bin/env`. Otherwise, we should support the most common interpreters for ELF files.

If I understand the [ELF] specification correctly, it is currently impossible to build an ELF executable outside the Nix store with dynamic linking that supports NixOS. (ELF does not support any dynamic resolution of the interpreter.) I guess you could even argue that this makes these interpreters even more important than `/bin/sh`.

Anyway, I agree that having these binaries at global paths is not ideal. I personally think that the concepts of [nix-ld] or [envfs] could be a good compromise. Both of them avoid the problem of `/bin/sh`, that it is always available (EDIT: in a specific version) regardless of the environment.

PS: Why does #69057 not exist anymore? I have found a bunch of references to this issue, which obviously do not work anymore.

[ELF]:
<https://refspecs.linuxfoundation.org/elf/elf.pdf>
[nix-ld]:
<https://github.com/Mic92/nix-ld>
"Mic92/nix-ld: Run unpatched dynamic binaries on NixOS"
[envfs]:
<https://github.com/Mic92/envfs>
"Mic92/envfs: Fuse filesystem that returns symlinks to executables based on the PATH of the requesting process."
