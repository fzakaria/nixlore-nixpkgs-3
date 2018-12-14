From: "arafangion" <arafangion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dwarf-fortress-full, nixos.qt5.full, and qtquickcontrols conflict
Date: Fri, 14 Dec 2018 05:12:15 +0000
Message-ID: <51989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51989
X-GitHub-Login: arafangion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installing multiple packages that use Qt tend to conflict.

Eg, as follows:
```
> nix-env -i qtquickcontrols
installing 'qtquickcontrols-5.11.1'
building '/nix/store/4m8zagapydrnq4ysnw5hib4znvkyr9p9-user-environment.drv'...
error: packages '/nix/store/cz50vrb5f6f1vpw10gx6kj2p5gil5b8z-qt-full-5.11.1/lib/qt-5.11/qml/QtQuick/PrivateWidgets/plugins.qmltypes' and '/nix/store/c25b88nw7a2r3sl16nxxcpfyxdv8341m-qtquickcontrols-5.11.1/lib/qt-5.11/qml/QtQuick/PrivateWidgets/plugins.qmltypes' have the same priority 5; use 'nix-env --set-flag priority NUMBER INSTALLED_PKGNAME' to change the priority of one of the conflicting packages (0 being the highest priority)
builder for '/nix/store/4m8zagapydrnq4ysnw5hib4znvkyr9p9-user-environment.drv' failed with exit code 1
error: build of '/nix/store/4m8zagapydrnq4ysnw5hib4znvkyr9p9-user-environment.drv' failed
```

### Steps to reproduce

nix-env -i dwarf-fortress-full
nix-env -i nixos.qt5.full
nix-env -i qtquickcontrols

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.1446.db561c90ef3 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1446.db561c90ef3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51989
