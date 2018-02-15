From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome3.gnome-disk-utility unable to find parted
Date: Thu, 15 Feb 2018 09:17:50 +0000
Message-ID: <34999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34999
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I ran gnome3.gnome-disk-utility via `nix-shell -p gnome3.gnome-disk-utility --run gnome-disks`.
I tried formatting a usb drive (by selecting it on the left, then selected "Format Disk" in the hamburger menu. After pressing the "Format…" button and asking for final confirmation, gnome-disk-utility complains about being unable to find parted. Passing `-p parted` to `nix-shell` doesn't help either.

![screenshot](https://user-images.githubusercontent.com/183879/36248925-671f878a-1239-11e8-8b5c-267d3c52708f.png)

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.18, NixOS, 18.03.git.e860b65 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre127302.e860b651d6e"`
 - channels(flokli): `"nixpkgs-unstable-18.03pre123927.5be70c39f3e, nixpkgs-18.03pre123927.5be70c39f3e, nixos-18.03pre123927.5be70c39f3e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34999
