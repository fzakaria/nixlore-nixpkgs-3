From: "dje4321" <dje4321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grub Default only supports signed integers
Date: Mon, 18 Jun 2018 06:38:08 +0000
Message-ID: <42152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42152
X-GitHub-Login: dje4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
boot.loader.grub.default only supports signed integers. Using "saved" inplace of the integer is supported by grub to boot the previously booted OS
http://www.gnu.org/software/grub/manual/grub/grub.html#Simple-configuration

### Steps to reproduce
Set `boot.loader.grub.default = "saved";` in your nixos config

## Technical details

Output of `nix-shell -p nix-info --run "nix-info -m"`
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.09pre142796.4b649a99d84 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42152
