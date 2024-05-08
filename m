From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemctl kexec always boots /nix/var/nix/profiles/system even if custom profile is selected in nixos-rebuild
Date: Wed, 08 May 2024 09:15:12 +0000
Message-ID: <50300.c2100130126@nixpkgs.nixlore.dev>
In-Reply-To: <50300@nixpkgs.nixlore.dev>
References: <50300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50300#issuecomment-2100130126
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i want systemctl reboot and systemctl kexec to end up in the same profile; which is currently not the case.

@flokli if I understand you correctly If we'd remove the `nixos/modules/system/boot/kexec.nix` module, `systemctl kexec` should already load the new boot loader entry from the bootloader and boot into the correct one. Of course this would only work for systemd-boot. But it does sound like it would implement the desired property as well.
