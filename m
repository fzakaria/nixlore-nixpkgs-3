From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: support i386-pc-elf target, make errors prettier
Date: Wed, 21 Nov 2018 07:31:18 +0000
Message-ID: <50562.c440564789@nixpkgs.nixlore.dev>
In-Reply-To: <50562@nixpkgs.nixlore.dev>
References: <50562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50562#issuecomment-440564789
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, as to why vendor part ("pc") can be significant: consider modern game consoles, most of them are x86, but they are not "pc" in the sense that they use a different boot sequence from the original IBM PC, which starts in the 16/32 bit real mode and uses some funny IO ports to switch to the real mode.

For x86, AFAIK, this doesn't really mean much for the compiler since CPU and north bridge are married to each other and code with no funny segmentation will work in all the modes on x86. But, clearly, there's code assembler can emit for real mode that it can't emit for protected (and vice versa), so there's a difference, it's just on x86 doing such things is not in fashionable. But, apparently, on other architectures the `vendor` part might actually significantly modify the opcodes assembler needs to emit and CPU need to execute to run the machine properly.

In short, you can't just disregard it unless you plan to never ever support something like that with nix cross-compiling infra.
