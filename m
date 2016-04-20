From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fcitx-qt5: fix build
Date: Wed, 20 Apr 2016 04:07:40 +0000
Message-ID: <14839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14839
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Without this change, the install phase fails with the following message:

```
CMake Error at platforminputcontext/cmake_install.cmake:50 (file):
  file INSTALL cannot copy file
  "/tmp/nix-build-fcitx-qt5-1.0.5.drv-0/fcitx-qt5-1.0.5/build/platforminputcontext/libfcitxplatforminputcontextplugin.so"
  to
  "/nix/store/5ixiz6661qki5a3crlv4q74hc6l8za7g-qtbase-5.5.1/lib/qt5/plugins/platforminputcontexts/libfcitxplatforminputcontextplugin.so".
Call Stack (most recent call first):
  cmake_install.cmake:39 (include)
```

@ttuegel I am not yet familiar with multiple outputs, is this the right way to address this problem?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14839
base-commit: d99eaf005c1f21fb190fb2aa3f8b2f63218829d8
