From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issues starting gnome-keyring outside MATE or GNOME
Date: Wed, 15 May 2019 10:26:27 +0000
Message-ID: <61539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61539
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Using the option:
```services.gnome3.gnome-keyring.enable```
should automatically start the gnome keyring. However, since a short period of time, the keyring is not started anymore.
This prevents all apps relying on the keyring to not work properly.


### Steps to reproduce
Use stable channel and enable the mentioned option by adding the following to your system's configuration.nix:
```services.gnome3.gnome-keyring.enable  = true```

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.42, NixOS, 19.03.172604.7cd2e4ebe8c (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(user): `"nixos-unstable-19.09pre179307.bc94dcf5002"`
 - channels(root): `"nixos-19.03.172604.7cd2e4ebe8c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61539
