From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth does not show password prompt with encrypted root
Date: Thu, 19 Jan 2023 09:40:19 +0000
Message-ID: <26722.c1396690823@nixpkgs.nixlore.dev>
In-Reply-To: <26722@nixpkgs.nixlore.dev>
References: <26722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26722#issuecomment-1396690823
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're using grub's cryptomount to unlock your luks you can't use plymouth for password prompt, because plymouth is part of the initrd and requires the kernel to already be running.

It's arguably better to do what you're doing though, since it means you can encrypt your `/boot` as well, albeit at a performance cost/limitation to LUKS1, or having to type passwords multiple times. It also only really helps if you use secure boot to verify grub.

People here let the initrd unlock their devices, which means that the kernel must have already started. It's the setup most commonly used by Linux distros out there, but requires leaving `/boot` unencrypted and because the initrd is never verified with secure boot it leaves your system vulnerable to evil maid attacks that swap in a malicious initrd.

Poettering has recently started a crusade against this poor state of affairs if you're curious about a potential better future approach: https://0pointer.de/blog/brave-new-trusted-boot-world.html

Probably will take a long time before adoption in NixOS though.
