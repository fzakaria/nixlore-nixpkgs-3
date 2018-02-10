From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libreoffice `.desktop` files not installed in user environment
Date: Sat, 10 Feb 2018 10:46:54 +0000
Message-ID: <34806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34806
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The libreoffice `.desktop` files do not appear to be properly installed in the user path.  This creates the following problems:

* Libreoffice not listed in the gnome shell overview
* can not use the "open with" libreoffice feature, for example to open a download in firefox

### Steps to reproduce

Add `libreoffice-fresh` to user environment

Open gnome shell overview, notice libreoffice is not listed

## Analysis

Running `find` on the environment, we can see that libreoffice's desktop files are not linked into the environment:

```
> find /etc/per-user-pkgs/sam/share | grep office
/etc/per-user-pkgs/sam/share/gsettings-schemas/collected-for-libreoffice
/etc/per-user-pkgs/sam/share/gsettings-schemas/collected-for-libreoffice/glib-2.0
/etc/per-user-pkgs/sam/share/gsettings-schemas/collected-for-libreoffice/glib-2.0/schemas
/etc/per-user-pkgs/sam/share/icons/soffice.ico
```

Visiting the libreoffice path (aka `cd $(dirname $(readlink $(which libreoffice)))`), we can see that `/share/applications` is linked to `/lib/libreoffice/share/xdg`.  That contains the expected `.desktop` files.

However, these files are never linked into the user environment.

I believe that the [buildenv builder](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/buildenv/builder.pl) is broken by `applications` being a symlink, as it iterates over the whole collection of files with their real paths (rather than with the symlink).  But I'm not amazing with perl; so that is just speculation.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.80, NixOS, 17.09.2961.3d985c45905 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(sam): `""`
 - channels(root): `"nixos-17.09.2961.3d985c45905"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34806
