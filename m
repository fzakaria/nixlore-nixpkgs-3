From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make efivarfs read-only by default
Date: Sat, 30 Jan 2016 23:08:04 +0000
Message-ID: <12697.c177326671@nixpkgs.nixlore.dev>
In-Reply-To: <12697@nixpkgs.nixlore.dev>
References: <12697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12697#issuecomment-177326671
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@heydojo Sorry for summoning you again but I'm interested in your argument about turning the machine off and on (let's agree we disagree on the general "safety net for uid 1" thing, UID 1 nowadays is misunderstood widely and people indeed have a lot of bad habits). If I understand correctly, the issue is that there are some things exposed as EFI variables, that are (a) not expected to be touched at all by the vendor, (b) are not touched by Windows, Linux (in normal circumstances) and other OSes, (c) persist through hard reset and are linked to some place in EEPROM instead of normal CMOS memory and (d) render system unusable if removed. One purely hypothetical example I can come up with is firmware checksums. Why do you think this can be found out by resetting the machine or reading manuals? I must admit I have not fully read original Arch thread about the issue so I may have misunderstood something.
