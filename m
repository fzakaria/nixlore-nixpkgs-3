From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemctl kexec always boots /nix/var/nix/profiles/system even if custom profile is selected in nixos-rebuild
Date: Tue, 13 Nov 2018 10:31:53 +0000
Message-ID: <50300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50300
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When doing `nixos-rebuild boot -p my-profile`  and then `systemctl kexec` I would
expect it to kexec into the just created profile, but it kexecs into my previous nixos configuration
that is in `/var/nix/profiles/system`



### Steps to reproduce
```
sudo nixos-rebuild boot  # make an entry in the system profile
# change /etc/nixos/configuration.nix
sudo nixos-rebuild boot -p hello  # make an entry in /var/nix/profiles/system-profiles/
sudo systemctl kexec
```
And we're rebooted into the old config instead of the new one.

This seems to be because the `kexec` module hardcodes the fact that boots are inside `/var/nix/profiles/system`

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/kexec.nix#L16-L18


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50300
