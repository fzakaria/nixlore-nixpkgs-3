From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: terminus not found by fontconfig in 18.03
Date: Wed, 28 Mar 2018 21:04:52 +0000
Message-ID: <38017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38017
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
With `pkgs.terminus_font`, a bitmap font, in `fonts.fonts`, as of 18.03 `fc-match Terminus` does not find the font, `fc-cache -v |grep fonts/terminus` returns `existing cache is valid: 0 fonts, 0 dirs`, and fontconfig-based programs formerly configured to use it switch to a fallback font.

In 17.09, the font is found correctly, and `fc-cache -v |grep fonts/terminus` returns `existing cache is valid: 18 fonts, 0 dirs`. Strangely, `xlsfonts` is able to find the font in both 17.09 and 18.03. `fc-scan` seems to successfully process the font files.

The contents of the font directory appear to be the same on both systems:
```
fonts.dir        ter-x12n.pcf.gz  ter-x16b.pcf.gz  ter-x18n.pcf.gz  ter-x22b.pcf.gz  ter-x24n.pcf.gz  ter-x32b.pcf.gz
fonts.scale      ter-x14b.pcf.gz  ter-x16n.pcf.gz  ter-x20b.pcf.gz  ter-x22n.pcf.gz  ter-x28b.pcf.gz  ter-x32n.pcf.gz
ter-x12b.pcf.gz  ter-x14n.pcf.gz  ter-x18b.pcf.gz  ter-x20n.pcf.gz  ter-x24b.pcf.gz  ter-x28n.pcf.gz
```

### Steps to reproduce

Set `fonts.fonts = [ pkgs.terminus_font ];` and attempt to use the font, e.g. with `fc-match Terminus`.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.27, NixOS, 18.03pre131327.0e7c9b32817 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03pre131327.0e7c9b32817"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38017
