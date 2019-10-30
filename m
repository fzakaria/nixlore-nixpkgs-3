From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: appimage-run: GLib-GIO-ERROR**: No GSettings schemas are installed on the system
Date: Wed, 30 Oct 2019 03:26:13 +0000
Message-ID: <72282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72282
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

I run pCloud.appimage with `appimage-run <path-to-this>` and get an error with `GLib-GIO-ERROR**: No GSettings schemas are installed on the system` when I do some action such as add a sync path.

I have tried to add `gsettings-desktop-schemas` and other packages such as `fuse` into `extraPkgs` by using `appimage-run.override`, but this problem is continuous.

This problem may appear on other appimages which use gsetting schemas.

**To Reproduce**
Steps to reproduce the behavior:
1. Download pCloud.appimage from [here](https://www.pcloud.com/en/download-free-online-cloud-file-storage.html)
2. override appimage-run with the necessary packages such as `fuse gsettings-desktop-schemas`
3. run this appimage and click sync -> add folder

**Expected behavior**
A clear and concise description of what you expected to happen.

Open a diaglog.

**Additional context**
My desktop manager is just sddm which is used on login, and run softwares in xmonad. Something like Gnome or KDE isn't used but the qt and gtk lib is installed by nix with dependencies automatically.

**Metadata**
`nix run nixpkgs.nix-info -c nix-info -m`
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 19.09.941.27a5ddcf747 (Loris)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.941.27a5ddcf747, nixos-unstable-20.03pre198214.4cd2cb43fb3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72282
