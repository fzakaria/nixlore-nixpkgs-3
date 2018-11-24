From: "seanparsons" <seanparsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Electron 3.0.5 crashes out with GLib-GIO-ERROR when launching open file dialog.
Date: Sat, 24 Nov 2018 15:16:58 +0000
Message-ID: <50985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50985
X-GitHub-Login: seanparsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Electron 3.0.5 from latest nixpkgs bombs out with the following error when the open file dialog is attempted to be displayed from within an Electron app:

`(electron:28153): GLib-GIO-ERROR **: 15:06:08.283: No GSettings schemas are installed on the system`

Previously with the 1.8.2 version this did not occur.

### Steps to reproduce

In my case I'm using a shell.nix file triggered from direnv to pull Electron onto my path for a particular shell session. An Electron application which uses the `showOpenDialog` function to trigger the open file dialog (I assume any dialog also triggers this) would be needed, as the Electron binary itself will start fine and load the web content with no problem.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 18.03.133295.c56ede78a08 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(sean): `""`
 - channels(root): `"nixos-18.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50985
