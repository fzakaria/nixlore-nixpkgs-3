From: "ktakanopy" <ktakanopy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't open gnome-tweak-tool on Arch Linux.
Date: Sun, 28 May 2017 18:35:49 +0000
Message-ID: <26193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26193
X-GitHub-Login: ktakanopy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Can't open gnome-tweak-tool.

Tested on arch-linux, kernel:
ArchLinux 4.9.8-1-ARCH #1 SMP PREEMPT Mon Feb 6 12:59:40 CET 2017 x86_64 GNU/Linux

### Steps to reproduce

Just open it in the shell.

## Technical details

Full log:

DEBUG   : Caching gsettings: <gtweak.gsettings._GSettingsSchema: org.gnome.shell>
DEBUG   : Shell version: [3, 22, 2]
DEBUG   : Caching gsettings: <gtweak.gsettings._GSettingsSchema: org.gnome.shell.overrides>
DEBUG   : Caching gsettings: <gtweak.gsettings._GSettingsSchema: org.gnome.desktop.input-sources>
DEBUG   : Caching gsettings: <gtweak.gsettings._GSettingsSchema: org.gnome.desktop.interface>
DEBUG   : Schema not translated org.gnome.mutter (domain: @GETTEXT_DOMAIN)
DEBUG   : Caching gsettings: <gtweak.gsettings._GSettingsSchema: org.gnome.mutter>
DEBUG   : Caching gsettings: <gtweak.gsettings._GSettingsSchema: org.gnome.desktop.peripherals.mouse>
DEBUG   : Caching gsettings: <gtweak.gsettings._GSettingsSchema: org.gnome.settings-daemon.peripherals.mouse>
INFO    : GSettings missing key org.gnome.desktop.interface (key gtk-enable-primary-paste)
DEBUG   : Caching gsettings: <gtweak.gsettings._GSettingsSchema: org.gnome.desktop.peripherals.touchpad>

(gnome-tweak-tool:32548): GLib-GIO-ERROR **: Settings schema 'org.gnome.shell' does not contain a key named 'disable-user-extensions'
Trace/breakpoint trap (imagem do núcleo gravada)

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26193
