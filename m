From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling networking.networkmanager introduces 5s pause during boot
Date: Mon, 04 Sep 2017 17:55:31 +0000
Message-ID: <28987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28987
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As per title the boot process stalls for 5 seconds, during that time no apparent activity occurs. After the pause the boot process continues as normal.
This appears to be a regression compared to 17.03 where I can't reproduce the issue.

### Steps to reproduce

1. Use the following configuration.nix:
  
    ```  
    { config, pkgs, ... }:
    {
     
      networking.networkmanager.enable = true;
      services.openssh.enable = true;
      users.extraUsers.pbogdan = {
         isNormalUser = true;
         uid = 1000;
         home = "/home/pbogdan";
         createHome = true;
         extraGroups = [ "wheel" ];
         password = "hunter2";
      };
    }

    ```
2. Build a VM:
  
    ```
    $ NIX_PATH="nixos-config=./configuration.nix:nixpkgs=https://nixos.org/channels/nixos-17.09/nixexprs.tar.xz" nixos-rebuild build-vm
    ```
3. Run the resulting VM and observe 5 seconds pause during boot.

## Technical details

* System: nixos-17.09beta43.0fd7ef61b2
* Nix version: 1.11.14
* Nixpkgs version: 17.09beta43.0fd7ef61b2
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28987
