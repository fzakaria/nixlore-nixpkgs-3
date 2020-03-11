From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_{,_latest,_testing}_hardened: enable 32-bit emulation
Date: Wed, 11 Mar 2020 17:05:23 +0000
Message-ID: <82006.c597753140@nixpkgs.nixlore.dev>
In-Reply-To: <82006@nixpkgs.nixlore.dev>
References: <82006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82006#issuecomment-597753140
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Kernel Self Protection Project [recommends](https://kernsec.org/wiki/index.php/Kernel_Self_Protection_Project/Recommended_Settings#x86_64) turning it off.

That said, I personally deploy at least 3 systems with this exact config, meaning hardened + ia32 emu, because I needed ia32.

What do users expect from this kernel? Maximum possible hardening or actually being able to use it on their systems without needing to recompile. Evidently a bunch of users have run into issues with this, that they weren't able to solve easily, as can be seen from the issues linked above. Will anyone run into any issues because we enable this? Is this an actual security risk to anyone and if so, do they rely on us not changing this option?

I highly doubt that. Personally, I have a custom kernel hardened config for systems where I care, anyways.
So my vote is a strong "Why not?".
