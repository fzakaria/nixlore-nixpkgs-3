From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: enlightenment and terminology can't find evas's generic loaders
Date: Mon, 27 Jun 2016 02:29:51 +0000
Message-ID: <16541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16541
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Enlightenment and terminology need evas_generic_loaders for loading svg icons and the likes. But those are packaged separately under evas.nix without the relevant dependencies and runtime library paths in place.
### Steps to reproduce

In Enlightenment, the menus and file-manager fail to render .svg icons.

In Terminology, tyls fails to do the same.
#### _Ugly_ workaround for debugging purposes

"mount /nix/store -o remount,rw" and link\copy the evas store to the efl store. Restart enlightenment or execute tyls in a directory with a .svg.
#### Notes
1. Regardless of the actual issue, please consider renaming evas.nix to evas_generic_loaders.nix.
2. evas_generic_loaders depend on the EFL during compilation. But the EFL requires the loaders in it's search path... Unless packaged together with a custom builder.sh like audio players ([deadbeef](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/audio/deadbeef) is a good example) package their plugins, it might be necessary to do some substantial wrapping.
3. For upstream, this was likely a licensing issue where the EFL is BSD while the loaders function as shims to non-compatible licenses.

@matejc @tstrobel @ftrvxmtrx

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16541
