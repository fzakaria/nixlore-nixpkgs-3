From: "tjswysqh-afk" <tjswysqh-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.kalgebra: KAlgebra Mobile fails to launch (missing QML module org.kde.kirigamiaddons.delegates)
Date: Thu, 17 Dec 2026 10:23:22 +0000
Message-ID: <603627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603627
X-GitHub-Login: tjswysqh-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

`kdePackages.kalgebra` ships both `org.kde.kalgebra.desktop` and `org.kde.kalgebramobile.desktop` ("KAlgebra Mobile"). Launching the mobile entry starts `kalgebramobile`, but no window appears. The process stays running and logs:

```
qrc:/main.qml:9:1: module "org.kde.kirigamiaddons.delegates" is not installed
```

The QML import path configured by the package wrapper does not include `kirigami-addons`.

### Steps to reproduce

1. Install `kdePackages.kalgebra` (e.g. `environment.systemPackages = [ pkgs.kdePackages.kalgebra ];`).
2. Run `kalgebramobile` or launch "KAlgebra Mobile" from the application launcher.
3. No window appears; the QML error above is logged and the process remains running.

### Minimal reproducer

```nix
# nix-build -E 'let pkgs = import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/a349d4b3ce421fa2a68b233bf13609665ebf0884.tar.gz") { config = {}; overlays = []; }; in pkgs.kdePackages.kalgebra'
# ./result/bin/kalgebramobile
```

### Expected behaviour

The KAlgebra Mobile window opens, like the regular `KAlgebra` desktop entry.

### Screenshots

_No response_

### Relevant log output

```console
qmlRegisterType requires absolute URLs.
QQmlApplicationEngine failed to load component
qrc:/main.qml:9:1: module "org.kde.kirigamiaddons.delegates" is not installed
```

### Additional context

Setting `QML_IMPORT_PATH` to the `kirigami-addons` QML directory lets the UI load:

```bash
QML_IMPORT_PATH=/nix/store/axw0cca95gq1040wx59w0i1zabd162bq-kirigami-addons-1.16.2/lib/qt-6/qml \
  kalgebramobile
```

Suggested fix: add `kirigami-addons` to `extraBuildInputs` in `pkgs/kde/gear/kalgebra/default.nix`. The package definition currently lists only `qtsvg`, `qtwebengine`, `ncurses`, and `readline` there.

Observed with `kdePackages.kalgebra-26.08.3`. On nixpkgs rev `a349d4b3ce421fa2a68b233bf13609665ebf0884` (`kdePackages.kalgebra-26.12.0`), `default.nix` still does not include `kirigami-addons`.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.8-cachyos-lto, NixOS, 27.05 (Axolotl), 27.05.20261209.a349d4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.36.0`
 - nixpkgs: `/nix/store/agx186f1zsr1bwdq57bf1mcz1x4nr7x7-source`
```

### Notify maintainers

---
@K900 @NickCao

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603627
