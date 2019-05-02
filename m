From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add support for booting as Xen dom0 on EFI systems
Date: Thu, 02 May 2019 06:29:27 +0000
Message-ID: <60485.c488565491@nixpkgs.nixlore.dev>
In-Reply-To: <60485@nixpkgs.nixlore.dev>
References: <60485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60485#issuecomment-488565491
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added another commit, some updates:
- Tested OK on actual hardware
- Rewrote `addEntry` to include support for booting under either EFI or BIOS using Xen within the same menu entry (tested both)
- Tested non-Xen booting still works fine (NixOS boot tests succeed, and I ran through the affected boot configurations manually OK)
- Did some other minor improvements and bits of cleanup

I'll remove the [WIP] bit from the title now, only outstanding question I have is whether Xen 4.5 should get EFI support, or just be removed or marked broken. Is there a specific reason it's still in nixpkgs?

It would be nice to add NixOS tests for Xen booting, but from what I understand it would likely require some effort to get the test driver to talk to the Xen dom0 VM nested within the outer QEMU VM.
