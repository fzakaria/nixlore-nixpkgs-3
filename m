From: "ysndr" <ysndr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kde-gtk-config: GLib-GIO-ERROR **: No GSettings schemas are installed on the system
Date: Fri, 13 Apr 2018 20:36:34 +0000
Message-ID: <38919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38919
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
when attempting to save gtk styles in KDE Settings module `kde-gtk-config` systemsettings will crash with following error:
```
Apr 13 18:28:11 nixos xsession[2505]: (systemsettings5:3557): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
Apr 13 18:28:11 nixos kernel: traps: systemsettings5[3557] trap int3 ip:7f5ef02bed91 sp:7fffe52c4320 error:0 in libglib-2.0.so.0.5400.3[7f5ef026f000+112000]
```

what is interesting is that most settings will actually be saved while others (such as prefering gtk3 styles) wont.

### Steps to reproduce
1. open `systemsettings5 > Application Style > GNOME Application Style (GTK)` 
2. make changes 
3. hit apply
4. no point 4

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131954.2569e482904 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03, nixos-unstable-18.09pre133640.ea145b68a01"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38919
