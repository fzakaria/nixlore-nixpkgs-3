From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Yakuake: fails to launch when installed as user and as part of system configuration
Date: Thu, 05 Apr 2018 10:17:29 +0000
Message-ID: <38455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38455
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On NixOS 18.03, running Yakuake is impossible for me, at least. I'm running GNOME 3, although I have installed KDE Plasma with:

```nix
services.xserver.desktopManager.plasma5.enable = true;
```

in my system configuration, yet running Yakuake returns:

```bash
Couldn't start kglobalaccel from org.kde.kglobalaccel.service: QDBusError("org.freedesktop.DBus.Error.ServiceUnknown", "The name org.kde.kglobalaccel was not provided by any .service files")
Segmentation fault
```

I get this error regardless of whether Yakuake is installed as user or as part of system configuration. Adding `libsForQt5.kglobalaccel` to my `environment.systemPackages` variable and rebuilding does not resolve the issue either, I get the same error. 

### Steps to reproduce
Cleanly install NixOS 18.03 with [this configuration](https://github.com/fusion809/NixOS-configs). Then execute `yakuake`. 

## Technical details
`nix-shell -p nix-info --run "nix-info -m"` returns:

```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131768.a74969256b0 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(fusion809): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38455
