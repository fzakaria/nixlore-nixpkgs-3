From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt58: extend darwin compatibility
Date: Sat, 25 Mar 2017 23:22:21 +0000
Message-ID: <24340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24340
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Enable failing QT-Modules for building `qt58.full` for `x86_64-darwin`:
- [x]  QTConnectivity
- [x]  QTLocation
- [x]  QTMultimedia
- [x]  QTSensors
~~- [ ]  QTWebEngine~~
~~- [ ]  QTWebKit~~

Wrap failing QT-Apps:
- [x] QTTools: `Assistant.app, Designer.app, Linguist.app, pixeltool.app, qdbusviewer.app, qml.app`
- [x] QTDeclarative: `qmleasing, qmlscene, qmltestrunner`

Enable darwin-specific QT-Modules:
- [x] QTMacextras

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24340
base-commit: efe12d665812e2c5f7c20513a829edff5b8b1977
