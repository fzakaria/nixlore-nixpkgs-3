From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] memtest86-efi: init at 8.0
Date: Sun, 05 May 2019 13:35:05 +0000
Message-ID: <60967.c489427108@nixpkgs.nixlore.dev>
In-Reply-To: <60967@nixpkgs.nixlore.dev>
References: <60967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60967#issuecomment-489427108
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Normally I would agree with you, but in this specific case `memtest86` has been broken since at least 16.09, so it is unlikely there is anyone still using it.

Actually on NixOS people would use it through the config option `boot.loader.grub.memtest86.enable` which use `memtest86plus` already. Probably explains why the broken status of legacy memtest86 remained unnoticed until now. In effect we were already using memtest86plus as the continuation of legacy memtest86 free.

> It is unlikely anyone will be surprised when it starts to require `allowUnfree`.

I'm not so sure but the important point here is that allowUnfree has legal consequences. On a server in a corporate context it's likely forbidden. Somehow I find mapping a proprietary software to a formerly free attribute name _might_ encourage _some_ users to mindlessly switch that boolean to true just to be able to go on. And I find myself uneasy with that. This is just my own subjective opinion and I'd welcome other contributors' input.

> when there are really only two pieces of software: MemTest86 and MemTest86+

But that is not the case : MemTest86 V4 and MemTest86 V8 are _not_ the same software at all. One is free and BIOS-only, the other is proprietary and UEFI-only. The confusion stems from PassMark decisions.

> That being said, I don't actually care about the name of the derivation that much, so if you're saying that you'll only merge in this PR if it is changed to be `memtest86-efi`, then I'll gladly make that change!

I actually looked at Arch/AUR and the name comes from them. I genuinely think it clarifies the difference between V4 (deprecated) and V8.
