From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub efi fails on latest nixos-unstable
Date: Wed, 22 Apr 2020 10:32:58 +0000
Message-ID: <61718.c617694930@nixpkgs.nixlore.dev>
In-Reply-To: <61718@nixpkgs.nixlore.dev>
References: <61718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61718#issuecomment-617694930
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So to summarize the issue above, there are 3 components:

- the firmware (BIOS or UEFI)
- the grub core image
- grub modules

The issue boils down to your firmware and your OS disagreeing about where the grub core image is.

The firmware points to the grub core image. The core image loads modules. The interface between core and modules is not stable.

If your OS is installing *core image* and *modules* to location A, but your firmware is loading the *core image* from location B, then at some point the (old, non-updated) *core image* at location B is not able to load the (new, updated) *modules* at location A.

The problem has always been there (mismatched core and modules), but you hadn't noticed until the interface between the two broke.
