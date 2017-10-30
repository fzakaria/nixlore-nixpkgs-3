From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: booting from luks drive fails with latest kernel
Date: Mon, 30 Oct 2017 11:18:30 +0000
Message-ID: <30940.c340415091@nixpkgs.nixlore.dev>
In-Reply-To: <30940@nixpkgs.nixlore.dev>
References: <30940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30940#issuecomment-340415091
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just verified this on my laptop and it worked just fine. I use `aes-xts-plain64` as well, after I've added `boot.kernelPackages = pkgs.linuxPackages_latest` to my `configuration.nix`, ran `nixos-rebuild boot` and rebooted, I've managed to boot into working system.

The main difference for me is that I use systemd-boot to boot from EFI instead of Grub2, but this shouldn't affect modules available to kernel at that stage.
