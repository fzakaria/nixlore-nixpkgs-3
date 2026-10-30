From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub2: 2.14 -> 2.16
Date: Fri, 30 Oct 2026 15:42:40 +0000
Message-ID: <567181.c6526853049@nixpkgs.nixlore.dev>
In-Reply-To: <567181@nixpkgs.nixlore.dev>
References: <567181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567181#issuecomment-6526853049
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030154240.iTaRtvwO0YN6RRcKooaowD97iOCk9Vm4vDWTxAW5esg@z>

> Haven't checked the other GRUB versions we have, but since @OPNA2608 tested her fix (that I've since incorporated in this PR) on all the GRUB variants

FWIW, all the `.passthru.tests` of the other GRUB variants resolve to the same tests as `grub2.passthru.tests`. I don't think we have any actual tests for anything but `grub2` (via VM tests that check MBR installing & booting on x86 [not all of them have their `meta.platforms` properly restricted btw, they just hang on aarch64-linux)) and `grub2_efi` (via VM tests that test ESP installation & EFI booting on platforms that support it).

The only variant that I went out of my way to test (by building an installer ISO and checking that it boots properly) is `grub2_ieee1275` on powerpc64-linux, because I rely on that for porting things.
