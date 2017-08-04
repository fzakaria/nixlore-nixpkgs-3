From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot create efi boot entry - No space left on device
Date: Fri, 04 Aug 2017 19:31:47 +0000
Message-ID: <27821.c320334588@nixpkgs.nixlore.dev>
In-Reply-To: <27821@nixpkgs.nixlore.dev>
References: <27821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27821#issuecomment-320334588
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was referring to the RAM-based Nix store used by the Live CD being full, not `/boot`. The "No space left on device" error can be misleading.

If you suspect the EFI variable storage is full, you can try `efi.canTouchEfiVariables = false` in your config.

When you installed Arch, did you use GRUB2 as the EFI boot manager or systemd-boot? The later is what NixOS uses.
