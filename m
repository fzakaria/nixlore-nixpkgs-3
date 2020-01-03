From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: add shared-mime-info to pcmanfm-qt
Date: Fri, 03 Jan 2020 21:34:33 +0000
Message-ID: <76901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76901
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
No default file associations are given in pcmanfm-qt, the default file manager in the lxqt desktop package, e.g. when i click on a USB drive in the status bar, its root folder is opened in VS Code instead of pcmanfm-qt.

Adding `shared-mime-info`to https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/lxqt/pcmanfm-qt/default.nix like here https://github.com/NixOS/nixpkgs/pull/35458/files or here https://github.com/NixOS/nixpkgs/pull/14217/files might help as it did for https://github.com/NixOS/nixpkgs/issues/12280

Other related PRs:
https://github.com/NixOS/nixpkgs/pull/58203  

**To Reproduce**
Steps to reproduce the behavior:
1. Install NixOS 19.09 with SDDM and LXQT desktop
2. add (unfree) VS Code to configuration.nix and rebuilt
3. run `xdg-mime query default inode/directory`and observe output: `code.desktop`


**Expected behavior**
`xdg-mime query default inode/directory`should return `pcmanfm-qt.desktop` when defaults are used.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
 - host os: `Linux 4.19.92, NixOS, 19.09.1748.ad1e1af5ad3 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-19.09.1748.ad1e1af5ad3, unstable-20.03pre194293.2436c27541b"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pcmanfm-qt lxqt
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76901
