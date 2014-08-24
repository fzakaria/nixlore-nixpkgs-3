From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd: Fixed to include/use modprobe config files
Date: Sun, 24 Aug 2014 15:17:33 +0000
Message-ID: <3505.c53196684@nixpkgs.nixlore.dev>
In-Reply-To: <3505@nixpkgs.nixlore.dev>
References: <3505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3505#issuecomment-53196684
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, should we just dereference all symlinks and thus copy the files in [hardware.firmware](https://github.com/NixOS/nixpkgs/blob/55af9461b2538e12f165cfb03c33e7478ee189ef/nixos/modules/services/hardware/udev.nix#L104-L109) or could that have any other implications?

Apart from that, for most systems we don't even need firmware at that stage in the boot process. So I'm not sure if leaving it out entirely would be best for now...
