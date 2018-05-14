From: "tiramiseb" <tiramiseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GSConnect GNOME Shell extension unable to find typelib
Date: Mon, 14 May 2018 06:33:24 +0000
Message-ID: <40474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40474
X-GitHub-Login: tiramiseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After manually installing the gsconnect@andyholmes.github.io GNOME extension on my account (from a package that is more recent than the one on extensions.gnome.org : see , I get the following error in the logs, and the extension is not working:
```
mai 13 18:15:18 sebastien gjs[10146]: JS ERROR: Error: Requiring GjsPrivate, version none: Typelib file for namespace 'Gtk', version '3.0' not found
                                      @resource:///org/gnome/gjs/modules/gettext.js:39:7
                                      @/home/sebastien/.local/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/service/daemon.js:5:7
```

If I manually start `daemon.js` and then restart GNOME Shell, it works. Looks like it may be related to how the environment is different for GNOME Shell itself (like I already encountered for the system-monitor extension for example).

There is an issue upstream here:
https://github.com/andyholmes/gnome-shell-extension-gsconnect/issues/77#issuecomment-388637385

@jtojnar maybe you can help?

### Steps to reproduce

Install the GSConnect extension, restart GNOME Shell.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.39, NixOS, 18.09.git.6db7f92 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-17.09.3047.8bce347f02f"`
 - nixpkgs: `/home/sebastien/Code/nixpkgs-channels` (which is a local clone of `nixos-unstable`).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40474
