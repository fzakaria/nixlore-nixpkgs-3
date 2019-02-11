From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: armv7l images are unable to run nixos-rebuild, nix, etc.
Date: Mon, 11 Feb 2019 21:13:03 +0000
Message-ID: <51798.c462496345@nixpkgs.nixlore.dev>
In-Reply-To: <51798@nixpkgs.nixlore.dev>
References: <51798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51798#issuecomment-462496345
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I never have used the sd_image with qemu, but I have used the (relatively) new [UEFI iso image for aarch64](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.iso_minimal.aarch64-linux). Using this, and a [valid aarch64 "bios" for qemu](https://hydra.nixos.org/job/nixos/release-18.09-aarch64/nixpkgs.OVMF.aarch64-linux) (look for the second output, its name should end with `-fd`) I was able to boot an aarch64 qemu, either with emulation (on x86_64) or even virtualisation (on an aarch64 host).
