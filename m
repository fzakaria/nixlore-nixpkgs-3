From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd.luks: remove x86_64/i586 AES modules
Date: Mon, 27 Apr 2020 13:51:32 +0000
Message-ID: <85074.c619999845@nixpkgs.nixlore.dev>
In-Reply-To: <85074@nixpkgs.nixlore.dev>
References: <85074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85074#issuecomment-619999845
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Emantor I'm using the systemd-boot EFI boot loader in this case:
```
boot.loader.systemd-boot.enable = true;
```
(I'm no expert, but on this machine, a Dell XPS 13 9360, I had to go with EFI rather than grub to get things working.)

Nonetheless, it sounds like your main point -- that the drive decryption doesn't use the kernel -- still applies.

I'll put a minimal reproducible configuration together and post it here. Thanks for all your help, by the way!
