From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME: gio, gvfs-open and gnome-open are all absent
Date: Thu, 18 Oct 2018 19:32:45 +0000
Message-ID: <48677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48677
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I can't use some GNOME functionality, like mailto links, because all GNOME tools to process xdg-email requests are absent from my system closure.

I want to use alot (which conveniently installs a desktop file that properly integrates into GNOME and **properly** processes all mailto syntax.

### Steps to reproduce
1. Install GNOME 3 system-wide
2. `grep "(gio|gnome-open|gvfs-open)" /run/current-system/sw/bin/xdg-email`
3. `which gio; which gvfs-open; which gnome-open`
By now, the issue should become obvious. If you're not understanding it, try to fire up Chromium and click on [this](mailto:nobody@example.com).

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.68, NixOS, 19.03pre151837.ca2ba44cab4 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1`
 - channels(root): `"nixos-19.03pre155123.32bcd72bf28"`
 - channels(kisik21): `"nixos-19.03pre151837.ca2ba44cab4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48677
