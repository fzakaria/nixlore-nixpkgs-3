From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] grsecurity improvements
Date: Tue, 20 May 2014 20:22:48 +0000
Message-ID: <1187.c43677852@nixpkgs.nixlore.dev>
In-Reply-To: <1187@nixpkgs.nixlore.dev>
References: <1187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1187#issuecomment-43677852
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman As @fread2281 said, PaX markings in binutils have no affect on non-grsecurity kernels. The problem is `paxctl` needs to rewrite the ELF header slightly to be compatible when you mark it so grsec can recognize it, so you must mark things at installation time - but doing so changes the output binary, and thus the results. That means if PaX markings were optional, you couldn't use Hydra to get binary builds - you'd have to build the binaries and mark yourself, which is fairly hostile to a lot of users.

The binutils changes mean that expressions will now only need to have the right _flags_ set ELF header in the expression via `paxctl`, they do not need to be marked or rewritten, and GCC will correctly emit the right ELF headers for PaX out of the box. The patches come from Hardened Gentoo and should be quite stable. But of course, this will require a full `stdenv` update for Linux.
