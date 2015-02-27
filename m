From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86+: fix reboot issues
Date: Fri, 27 Feb 2015 23:38:55 +0000
Message-ID: <6593.c76493335@nixpkgs.nixlore.dev>
In-Reply-To: <6593@nixpkgs.nixlore.dev>
References: <6593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6593#issuecomment-76493335
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin It's now based on source with the patches that I found at Fedora. I've tested it the same way, seems to work correctly.

~~Also, I saw that at the moment not `all` is build (`buildFlags = "memtest.bin";`). The makefile can also build a file called `memtest`. I gathered from Fedora's package that this file is for UEFI systems, whereas memtest.bin is only useful for legacy bioses. At the moment NixOS doesn't have a memtest for UEFI, but by enabling the `memtest` file we can add it to the live ISO for UEFI as well. This relates well to #4678. Should I make a new PR for this?~~
EDIT: Upon further investigation: memtest86 has UEFI support. Memtest86+ does not. The binaries that memtest86+ can generate are memtest.bin (for booting) and memtest (an ELF executable). The ELF executable isn't very useful, so it's good like it is.
