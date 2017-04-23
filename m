From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add channel-critical tests for all display managers
Date: Sun, 23 Apr 2017 01:54:29 +0000
Message-ID: <25131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25131
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

Add channel-critical tests for all display managers in order to prevent unnecessary breakage through side effects, mistakes, etc.

## TODO (volunteers wanted :smile:)

Add tests for the following display managers
- [ ] lightdm
- [x] slim (dc87b5587e3fb39e96e6b965a26f324daf7508f8 added a test)

Fix the tests for the following DMs:
- [ ] gdm

## Current situation (2017-04-29)

- [x] SDDM
  - [x] Test: [sddm.nix](https://github.com/NixOS/nixpkgs/blob/352e335f3d643b84f34d5c102a4828712924a267/nixos/tests/sddm.nix)
  - [x] Release-critical: [release-combined.nix#L95](https://github.com/NixOS/nixpkgs/blob/352e335f3d643b84f34d5c102a4828712924a267/nixos/release-combined.nix#L95)
- [ ] LightDM
  - [x] Test: [lightdm.nix](https://github.com/NixOS/nixpkgs/blob/9153d8ed640e4df38422cad89a72a43c9df9f057/nixos/tests/lightdm.nix)
  - [ ] Release-critical: [release-combined.nix#L69](https://github.com/NixOS/nixpkgs/blob/9153d8ed640e4df38422cad89a72a43c9df9f057/nixos/release-combined.nix#L69) (disabled)
- [x] SLiM
  - [x] Test: [slim.nix](https://github.com/NixOS/nixpkgs/blob/dc87b5587e3fb39e96e6b965a26f324daf7508f8/nixos/tests/slim.nix)
  - [x] Release-critical: [release-combined.nix#L97](https://github.com/NixOS/nixpkgs/blob/dc87b5587e3fb39e96e6b965a26f324daf7508f8/nixos/release-combined.nix#L97)
- [ ] GDM
  - [x] Test: [gnome3-gdm.nix](https://github.com/NixOS/nixpkgs/blob/ce953d0bc90f17dfc35f0e498cfe192bfad0cc20/nixos/tests/gnome3-gdm.nix)
  - [ ] Release-critical: no (only a `Gnome` test with the fake/auto DM)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25131
