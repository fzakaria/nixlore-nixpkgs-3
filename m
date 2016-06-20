From: "paspanag" <paspanag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grub + efi broken
Date: Mon, 20 Jun 2016 21:22:37 +0000
Message-ID: <16374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16374
X-GitHub-Login: paspanag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently booting an efi system with grub is broken. Tried to install using 

``` nix
{               
        boot.loader.grub = {
                enable = true;
                version = 2;
                efiSupport = true;
                device = "nodev";};
        boot.kernelPackages = pkgs.linuxPackages_4_5;
}

```

Replaced the grub parts with systemd boot and it works. When I tried to use this config again, it reported success but the boot is still under systemd boot.
- System: 16.09pre85572.20a8349
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre85572.20a8349

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16374
