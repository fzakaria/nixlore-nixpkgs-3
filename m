From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot failed to install bootloader when install nixos using live CD
Date: Thu, 09 Feb 2017 00:51:16 +0000
Message-ID: <22561.c278512058@nixpkgs.nixlore.dev>
In-Reply-To: <22561@nixpkgs.nixlore.dev>
References: <22561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22561#issuecomment-278512058
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like starting with v232 systemd-boot now requires `/etc/machine-id` to be present. A quick-fix for your problem would be to run `systemd-machine-id-setup --root=/mnt` before `nixos-install`. The long term fix would be to run the same command in `nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py`. Can you confirm that?
