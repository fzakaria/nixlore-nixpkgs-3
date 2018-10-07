From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Adding a /opt symlink for easier installation of non-free, closed-source packages
Date: Sun, 07 Oct 2018 18:43:35 +0000
Message-ID: <47997.c427676598@nixpkgs.nixlore.dev>
In-Reply-To: <47997@nixpkgs.nixlore.dev>
References: <47997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47997#issuecomment-427676598
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien thanks! That seems a good option but I'm still running into problems: first try was the approach above, but then I got the following error:
`ld.so: object \'/nix/store/7kp9vz0id1rnd8iqs8wsxyp4ysmgmlz3-libredirect-0/lib/libredirect.so\' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.`

Logical as the driver is 32-bit (stupid me). But then tried with:
`--set LD_PRELOAD "${pkgs.pkgsi686Linux.libredirect}/lib/libredirect.so"`
to force the 32 bit version of libredirect.so, same error message with ELFCLASS32 instead of ELFCLASS64!

What do I miss? For information, here is the result of file on the executable:
`brcupsconfpt1: ELF 32-bit LSB executable, Intel 80386, version 1 (SYSV), dynamically linked, interpreter /nix/store/a0d6q18gxggcvb5x24nrdg6nvhbnipnb-glibc-2.27/lib/ld-linux.so.2, for GNU/Linux 2.2.0, stripped`
