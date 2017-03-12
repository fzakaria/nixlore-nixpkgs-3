From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtualbox crashes when opening file selection dialog
Date: Sun, 12 Mar 2017 04:10:16 +0000
Message-ID: <23785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23785
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Virtualbox crashes when calling any file selection dialog.
But the error disappears when virtualbox is executed by root (`sudo VirtualBox`)

### Steps to reproduce

> Run VirtualBox on cmdline
> Create a machine the regular way
> In the menu, Settings > Storage, try to insert a disk or DVD image (calling the dialog)
> Voilà, crash!

Terminal output:

> 
> ** (VirtualBox:14517): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
> Qt WARNING: libpng warning: iCCP: known incorrect sRGB profile
> 
> (VirtualBox:14517): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
> Trace/breakpoint trap
> 

Opinion: I think the error is related to the last line, GLib-GIO-ERROR. There are some other apps with the same behaviour, as Emacs (related in #23160).

## Technical details

* System: NixOS 17.09pre102667.2839b10 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: coincides with the system one

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23785
