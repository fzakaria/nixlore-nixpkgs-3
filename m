From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: always pass --build, --host to configure
Date: Tue, 24 May 2022 17:35:27 +0000
Message-ID: <87909.c1136246771@nixpkgs.nixlore.dev>
In-Reply-To: <87909@nixpkgs.nixlore.dev>
References: <87909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87909#issuecomment-1136246771
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

radare2 failed to build
fails even if i comment these 2 lines
https://github.com/NixOS/nixpkgs/blob/0292979f815e34504f47e530a7cd475339a26b89/pkgs/development/tools/analysis/radare2/default.nix#L74-L75

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/k3r0z7a4fbs13y7mpjvn8cq16xlmiamc-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
configure flags: --prefix=/nix/store/z39jzlhlwz3kc97nr6472lkc58bx56ry-radare2-5.6.8 --with-sysmagic --with-syszip --wit>
configure-plugins: Loading ./plugins.cfg ..
configure-plugins: Generating libr/config.h
configure-plugins: Generating libr/asm/d/config.inc
configure-plugins: Generating libr/config.mk
SHARED: io.shm
STATIC: anal.6502 anal.6502_cs anal.8051 anal.amd29k anal.arc anal.arm_cs anal.arm_gnu anal.arm_v35 anal.avr anal.bf an>
cp: './plugins.cfg' and 'plugins.cfg' are the same file
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-gnu
checking target system type... x86_64-unknown-linux-gnu
using crosscompilation mode.
checking for working directories... current
using prefix '/nix/store/z39jzlhlwz3kc97nr6472lkc58bx56ry-radare2-5.6.8'
checking for c compiler... no
cleaning temporally files... done
ERROR: x86_64-unknown-linux-gnu-gcc cannot create executables
```
