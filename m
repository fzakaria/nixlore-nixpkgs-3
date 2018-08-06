From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GVim built against GTK 3 can't find icons
Date: Mon, 06 Aug 2018 23:36:59 +0000
Message-ID: <44580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44580
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I start a version of GVim from `vim_configurable` built against GTK 3, as is the default as of commit 9ac7ec7fc77b015c49ef4698b78ce0c068b7dabf, I get the following message:
```
(gvim:16055): Gtk-WARNING **: 23:26:45.710: Could not find the icon 'document-open-ltr'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
        http://icon-theme.freedesktop.org/releases
```
Versions of GVim from `vim_configurable` built against GTK 2 do not give me this message.

### Steps to reproduce
```
$ nix-build -E '(import <nixpkgs> {}).vim_configurable.override {guiSupport = "gtk3";}'
$ ./result/bin/gvim
```
For comparison:
```
$ nix-build -E '(import <nixpkgs> {}).vim_configurable.override {guiSupport = "gtk2";}'
$ ./result/bin/gvim
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.09pre147850.2428f5dda13 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre147850.2428f5dda13"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44580
