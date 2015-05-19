From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager VPN support isn't working
Date: Tue, 19 May 2015 22:27:09 +0000
Message-ID: <7908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7908
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that since db3b86560f11437e260ae6d6661c69fb5bb36c75, network manager can no longer load the VPN modules properly. It was previously working with

```
  environment.systemPackages = with pkgs; [
    ...
    gnome3.networkmanagerapplet
    gnome3.networkmanager_openconnect
    gnome3.networkmanager_openvpn
    ...
  ];
```

in my `configuration.nix`. Now the VPNs I had configured previously don't show up in the VPN submenu and when I try and create a new VPN there are no options to select OpenConnect or OpenVPN.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7908
