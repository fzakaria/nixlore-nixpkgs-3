From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] pyqt5: make qtwebkit optional, disable by default
Date: Mon, 10 Dec 2018 21:27:55 +0000
Message-ID: <51846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51846
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

qtwebkit appears to be unsupported in Qt 5.11. We are using some old port
https://github.com/NixOS/nixpkgs/blob/475d653afdbd8fe3e00ccfd22a30014b0df7aeaa/pkgs/development/libraries/qt-5/5.11/default.nix#L39-L48
and it is broken on darwin. We are likely will be looking to be phasing out QtWebKit in the future as it will break and have more and more security problems. It is nice to have packages that still rely on it to be marked out.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
- [x] Tested compilation of all pkgs that depend on this change using `nix-review pr 51846`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- Test if QtWebKit is needed (`grep -r QtWebKit ...` and try to run the binary)
   - [x] anki
   - [x] blink - broken runtime, but grep shows that it does import QtWebKit and QtWebKitWidgets
     - [x] fix
     - [ ] test (Segfaults on master)
   - [x] cadence - works, but could potentially try to import QtWebKitWidgets
     - [x] fix
     - [x] test
   - [x] calibre - imports QtWebKitWidgets
     - [x] fix
     - [x] test
   - [x] cura
   - [x] ~electron-cash - was broken on Hydra due to cytoolz, setup-release.py says it needs PyQt5.QtWebKit~ *doesn't need QtWebKit*
   - [x] electrum - crashes, grep QtWebKit on sources gives nothing
   - [x] electrum-ltc
   - [x] flent
   - [x] frescobaldi - imports QtWebKitWidgets
     - [x] fix
     - [x] test
   - [x] git-cola - ~imports QtWebKitWidgets~ *imports QtWebKitWidgets, but only if QtWebEngine is not available*
   - [x] gns3-gui
   - [x] hplip
   - [x] hplipWithPlugin
   - [x] ihaskell - depends on jupyter
   - [x] kmymoney
   - [x] krop
   - [x] leo-editor - if QtWebKit is not available seems to gracefully switch to QtWebEngine
   - [x] manuskript
   - [x] multibootusb
   - [x] nagstamon
   - [x] openshot-qt - imports QtWebKitWidgets
     - [x] fix
     - [x] test
   - [x] picard
   - [x] plover.dev
   - [x] python27Packages.jupyter
   - [x] python27Packages.ovito
   - [x] python27Packages.poppler-qt5
   - [x] python27Packages.qtconsole
   - [x] python27Packages.weboob
   - [x] python37Packages.jupyter
   - [x] python37Packages.ovito
   - [x] python37Packages.poppler-qt5
   - [x] python37Packages.qtconsole
   - [x] python37Packages.uranium
   - [x] scudcloud - needs QtWebKitWidgets
     - [x] fix
     - [x] test
   - [x] qarte
   - [x] qutebrowser
   - [x] spyder
   - [x] tribler
   - [x] urh
 - Investigate failed builds
   - [x] gitAndTools.git-annex-metadata-gui - broken on Hydra due to git-annex-adapter, grep QtWebKit on sources gives nothing
   - [x] mnemosyne - broken on Hydra due to objgraph, judging by sources it uses QtWebEngine, grep QtWebKit on sources gives nothing
   - [x] rapid-photo-downloader - broken on Hydra due to rawkit, grep QtWebKit on sources gives nothing

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51846
base-commit: d6805baded1eb30914b9f08e06936acfa9125fea
