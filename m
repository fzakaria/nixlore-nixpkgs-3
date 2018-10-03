From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: khelpcenter doesn't execute on a non-KDE system
Date: Wed, 03 Oct 2018 03:08:56 +0000
Message-ID: <47698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47698
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Details

KHelpCenter fails to due to a stylesheet error when run on a machine that has nothing installed from KDE otherwise. This means it has an impurity.

## Steps to reproduce

```
$ nix-shell -p kdeApplications.khelpcenter --run khelpcenter
kf5.kio.core: Refilling KProtocolInfoFactory cache in the hope to find "khelpcenter"
kf5.kio.core: Refilling KProtocolInfoFactory cache in the hope to find "ghelp"
kf5.kio.core: Refilling KProtocolInfoFactory cache in the hope to find "khelpcenter"
kf5.kio.core: Refilling KProtocolInfoFactory cache in the hope to find "help"
kf5.kio.core: Refilling KProtocolInfoFactory cache in the hope to find "khelpcenter"
kf5.kio.core: Refilling KProtocolInfoFactory cache in the hope to find "info"
kf5.kio.core: Refilling KProtocolInfoFactory cache in the hope to find "khelpcenter"
kf5.kio.core: Refilling KProtocolInfoFactory cache in the hope to find "man"
kf5.kio.core: Refilling KProtocolInfoFactory cache in the hope to find "glossentry"
kf5.kio.core: Refilling KProtocolInfoFactory cache in the hope to find "help"
kf5.kservice.services: KServiceTypeTrader: serviceType "QImageIOPlugins" not found
org.kde.khelpcenter: "No valid search handler found."
kf5.kxmlgui: cannot find .rc file "khelpcenterui.rc" for component "khelpcenter"
QFSFileEngine::open: No file name specified
QIODevice::read (QFile, ""): device not open
!!!!!!! ERROR !!!!!!! - KHTML default stylesheet version mismatch. Aborting. Check your installation. File used was: . Expected STYLE_VERSION 1

/tmp/nix-shell-15774-0/rc: line 1: 16317 Aborted                 khelpcenter
```

## Technical details

```
$ nix-shell -p nix-info --run 'nix-info -m'
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.56, NixOS, 18.03.132915.d6c6c7fcec6 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.132915.d6c6c7fcec6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

cc @ttuegel @vandenoever as you appear to maintain quite a lot of KDE packages and khelpcenter apparently has no maintainer currently.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47698
