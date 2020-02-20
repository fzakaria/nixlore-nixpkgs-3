From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma-desktop/latte-dock Error loading OMI file
Date: Thu, 20 Feb 2020 17:35:44 +0000
Message-ID: <80653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80653
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On latest nixpkgs-unstable, kde-plasma and latte-dock fail to start. Instead, each widget displays:

```
Error loading OMI file: file///nix/store/****latte-dock-0.9.7/share/plasma/plamoids/org.kde.latte.containment/contents/ui.qml:1627:9: Type applet AppletItem unavailable.
```

**To Reproduce**
Steps to reproduce the behavior:
1. add nixpkgs-unstable channel
2. sddm/kde enable
3. add latte-dock

This is fixed by running latte-dock replace which makes me think it might be related to the KDE startup issue in  #79707 and issue #80550 
**Screenshots**
If applicable, add screenshots to help explain your problem.
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.20, NixOS, 20.09pre213994.e2b4abe3c8f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre213994.e2b4abe3c8f"`
 - channels(mjlbach): `"home-manager, nixpkgs-20.09pre213040.f77e057cda6"`
 - nixpkgs: `/home/mjlbach/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80653
