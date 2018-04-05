From: "ivan-timokhin" <ivan-timokhin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing dependencies for gramps
Date: Thu, 05 Apr 2018 12:54:53 +0000
Message-ID: <38463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38463
X-GitHub-Login: ivan-timokhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

At launch, `gramps` complains that

```
Gdk, Gtk, Pango or PangoCairo typelib not installed.
Install Gnome Introspection, and pygobject version 3.12 or later.
Then install introspection data for Gdk, Gtk, Pango and PangoCairo

Gramps will terminate now.
```

…and terminates.

### Steps to reproduce

```
nix-shell -p gramps --run gramps
```
or
```
nix run -f channel:nixpkgs-unstable gramps -c gramps
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131792.becbe4dbe16 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03.131792.becbe4dbe16"`
 - channels(ivan): `"nixpkgs-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38463
