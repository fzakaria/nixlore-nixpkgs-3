From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Network manager on KDE: can't configure network
Date: Tue, 26 Feb 2019 12:23:48 +0000
Message-ID: <56410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56410
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After installing Network manager on KDE, I cannot configure the network/add vpn/...: nothing happens when I click on the button "Configure network".

### Steps to reproduce

Install KDE plasma and network manager:

    services.xserver.desktopManager.plasma5.enable = true;
    networking.hostName = "myhostname"; # Define your hostname.
    networking.hostId = "abcdef01";
    # Enable network manager
    networking.networkmanager.enable = true;
    users.extraUsers.myuser.extraGroups = ["wheel" "networkmanager"];

and install it:

    sudo nix-channel --update && sudo nixos-rebuild switch

Finally, reboot, check that your user belongs to the `networkmanager` group:

    $ groups
    users wheel networkmanager

and click on the network manager icon in the trailbar > button "configure the network" (translated). Nothing happens:

![screenshot_20190226_132122](https://user-images.githubusercontent.com/2164118/53412343-6c517c00-39c9-11e9-9924-e23d8d1c3920.png)

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

    $ nix-shell -p nix-info --run "nix-info -m"
     - system: `"x86_64-linux"`
     - host os: `Linux 4.14.102, NixOS, 19.03pre170287.19eedaf867d (Koi)`
     - multi-user?: `yes`
     - sandbox: `yes`
     - version: `nix-env (Nix) 2.2`
     - channels(myuser): `""`
     - channels(root): `"nixos-19.03pre170287.19eedaf867d"`
     - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56410
