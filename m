From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some applications are missing icons in gnome-shell activity and dock (not reproducible in a fresh account)
Date: Sun, 02 Sep 2018 07:37:19 +0000
Message-ID: <45935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45935
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have several applications (installed with `nix-env -i`) that are missing icons in gnome-shell activity and dock (dash-to-dock).  Here are a few: Chromium, Emacs, Inkscape,  Geary, LibreOffice, VLC.

Firefox was also missing the icon, but it was fixed: #38536.

Similar issues are mentioned in #247 and #16758.

There is no problems with applications installed using `environment.systemPackages`.

### Steps to reproduce

I cannot currently reproduce the issue in a fresh user account, but I have it in my user accounts on two different machines.

In my case, with GNOME desktop:
```shell
nix-env -i vlc
```
If i restart gnome-shell and look for VLC, the VLC icon is missing.

## Technical details

Output of `nix-shell -p nix-info --run "nix-info -m"`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.67, NixOS, 18.03.133183.a37638d4670 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(alexey): `"nixos-17.03-17.03.1949.78e9665b48f, nixos-17.09-17.09.3238.e984f9e48e1"`
 - channels(root): `"nixos-18.03.133183.a37638d4670"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45935
