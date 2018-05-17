From: "dwarfmaster" <dwarfmaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken cmake file with Qt5.10 full
Date: Thu, 17 May 2018 21:57:16 +0000
Message-ID: <40706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40706
X-GitHub-Login: dwarfmaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When invoking CMake on a project that depends on Qt5, cmake complain that the ```/nix/store/...-qt-full-5.10.1/lib/cmake/Qt5Gui/Qt5Gui_QICNSPlugin.cmake``` file refer to the ```/nix/store/...-qtbase-5.10.1-bin/lib/qt-5.10/plugins/imageformats/libqicns.so``` file, and that this last one doesn't exists, thus failing.

**EDIT** After some more investigations, it turns out that the ```Qt5Gui_QICNSPlugin.cmake``` file only refer to ```imageformats/libqicns.so```, which is not (and as never been) part of qtbase but is part of qtimageformats. This is because ```Qt5GuiConfig.cmake``` (in qt-full, but generated from the qtbase repository), when calling a ```*Plugin.cmake```, prefix the path they give by the absolute path to ```qtbase```.


### Steps to reproduce

Try to invoque ```cmake``` on this repository ```https://github.com/paceholder/nodeeditor``` for example.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.30, NixOS, 17.09.git.bdf11d9f973 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.9`
 - channels(root): `"nixos-16.09.1824.ae92cb4"`
 - nixpkgs: `/home/luc/.nixpkgs/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40706
