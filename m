From: "witkamp" <witkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /etc/hosts missing localhost 15.09.1012.9fe0c23 (Dingo)
Date: Thu, 11 Feb 2016 00:09:45 +0000
Message-ID: <12928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12928
X-GitHub-Login: witkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default the `/etc/hosts` file empty

Setting  `network.extraHosts = ""` produces a `/etc/hosts` file with localhost defined as expected.

I would expect the `/etc/hosts/` file would contain localhost definitions by default.

This is my `configuration.nix` file
```
{ config, pkgs, ... }: {
  imports = [ <nixpkgs/nixos/modules/installer/scan/not-detected.nix> ];
  fileSystems."/" = { device = "/dev/sda1"; fsType = "ext4"; };
  swapDevices = [ ];
  nix.maxJobs = 24;
  # Use the gummiboot efi boot loader.
  boot.loader.gummiboot.enable = true;
  networking = {
#    extraHosts = "";        # Needed to generate /etc/hosts
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12928
