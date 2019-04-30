From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hardware.deviceTree: new module
Date: Tue, 30 Apr 2019 10:09:15 +0000
Message-ID: <60422.c487897367@nixpkgs.nixlore.dev>
In-Reply-To: <60422@nixpkgs.nixlore.dev>
References: <60422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60422#issuecomment-487897367
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spoiler alert: the example suggested doesn't work as-is.

The initial problem is that the .dtb file in `raspberrypifw` is not named according to the uboot convention. I will fix this for the `raspberryPiDtbs` derivation (see `pkgs/os-specific/linux/kernel/linux-rpi.nix` for similar). EDIT: In fact, this should probably be fixed in `uboot-builder.nix`, not `linux-rpi.nix`, since it's a uboot specific problem.

Secondly, once the `w1-gpio` overlay is enabled, the boot process hangs after loading the kernel. This could be a hardware issue though, I haven't confirmed that my 1-wire device works on stock raspbian.
