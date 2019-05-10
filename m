From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.nameservers does not work with networkmanager
Date: Fri, 10 May 2019 08:38:51 +0000
Message-ID: <61230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61230
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I wanted to switch my dns server. After searching through `man configuration.nix`, it seemed that the option to set for that would be `networking.nameservers`. It didn't have any effect though. I assume that is because I use networkmanager. Using `networkmanager.insertNameservers` instead had the effect I wanted (confirmed by `cat /etc/resolv.conf`). This is at best confusing for users.

### Steps to reproduce

```nix
networking = {
	networkmanager.enable = true;
	nameservers = [ "8.8.8.8" ];
	# networkmanager.insertNameservers = [ "8.8.8.8" ];
};
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.41, NixOS, 19.09pre179224.8e1852ac7e7 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre179224.8e1852ac7e7, nixos-unstable-small-19.09pre179138.9d208b26995, pkgs-unstable-19.09pre178895.9ebc6ad944c, unstable-19.09pre179224.8e1852ac7e7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61230
