From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-gpt-auto-generator fails when switching configurations
Date: Mon, 26 Feb 2018 19:47:10 +0000
Message-ID: <35681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35681
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a system with UEFI boot that, when changing the NixOs configuration with `nixos-rebuild switch` prints the following error:
```
systemd-gpt-auto-generator[1765]: Failed to dissect: Input/output error
```
After that the new configuration is effective, but after reboot, the system boots to the old configuration. There is no way to boot directly into the new configuration, because the switch failed to upgrade the boot partition.

### Steps to reproduce

1. Create a NixOS installation using UEFI:
```
boot.loader.systemd-boot.enable = true;
```
2. Boot into the installation
3. Change the `configuration.nix`
4. Run `nix-rebuild switch`. At some point towards the end, we can see the error in the terminal: `systemd-gpt-auto-generator[1765]: Failed to dissect: Input/output error`.
5. Reboot: the old configuration is effective again.

## Possible solutions

The problem has been acknowledged and fixed upstream in `systemd` https://github.com/systemd/systemd/issues/5806
A fix exists in `systemd` version `237`.

##  Severity

The problem makes NixOs unusable on affected systems (in my case, an Intel Compute Card). I have tried using GRUB instead without success, since this is a UEFI-only machine. Grub in Efi mode did not work either.

I am a bit desperate, I love NixOs and want to use it here :cry:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35681
