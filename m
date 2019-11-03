From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kontact is crashing on startup with message "KSycoca unavailable."
Date: Sun, 03 Nov 2019 09:40:11 +0000
Message-ID: <72681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72681
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Everytime I try to start kontact by clicking the icon or using a konsole, it is crashing.
In the konsole, I get the following Message:

```
org.kde.pim.grantleetheme: Cannot load template "loading_kontact.html" , please check your installation
KSycoca unavailable. Kontact will be unable to find plugins.
```

If I am running strace on kontact, I get a bunch of the following message before its crashing.

```
access("/home/username/.cache/ksycoca5_de_ueVr0R4OmLUqIcToaW7uUJwVovU=", R_OK) = -1 ENOENT (No such file or directory)
nanosleep({tv_sec=1, tv_nsec=0}, 0x7ffcd133cce0) = 0
```

So kontact is trying to access the non existing file `ksycoca5_de_ueVr0R4OmLUqIcToaW7uUJwVovU=`. However, if I copy one of the other `ksycoca_de_*` files in the cache directory as the missing name, I can start kontact via konsole. But I still cant start kontact via icon.

The use of the command `kbuildsycoca5 --noincremental` has no effect. Also the removing of all `ksycoca_de_*` files before this command has no effect.

### Steps to reproduce

Regular installation of plasma5 with sddm. My plasma specific configuration looks like:

```
$ cat /etc/nixos/plasma5.nix 
{ config, lib, pkgs, ... }:
{
    environment.systemPackages = with pkgs; [
      akonadi
      kdeApplications.akonadi-calendar
      kdeApplications.akonadi-contacts
      kdeApplications.akonadi-import-wizard
      kdeApplications.akonadi-mime
      kdeApplications.akonadi-notes
      kdeApplications.akonadi-search
      kdeApplications.akonadiconsole
      kdeApplications.dolphin-plugins
      kdeApplications.grantleetheme
      kdeApplications.kalarm
      kdeApplications.kdegraphics-thumbnailers
      kdeApplications.kdepim-addons
      kdeApplications.kdepim-apps-libs
      kdeApplications.kdepim-runtime
      kdeApplications.kgeography
      kdeApplications.kget
      kdeApplications.kgpg
      kdeApplications.kimap
      kdeApplications.kio-extras
      kdeApplications.kleopatra
      kdeApplications.kmail
      kdeApplications.kmail-account-wizard
      kdeApplications.kmailtransport
      kdeApplications.konsole
      kdeApplications.kontact
      kdeApplications.kontactinterface
      kdeApplications.korganizer
      kdeApplications.kpimtextedit
      kdeApplications.ksmtp
      kdeApplications.ksystemlog
      kdeApplications.kwalletmanager
      kdeApplications.mailcommon
      kdeApplications.mailimporter
      kdeApplications.marble
      kdeApplications.mbox-importer
      kdeApplications.okteta
      kdeApplications.okular
      kdeApplications.pim-data-exporter
      kdeApplications.pim-sieve-editor
      kdeApplications.pimcommon
      kdeApplications.print-manager
      kdeApplications.spectacle
      konversation
      libsForQt5.grantlee
      pavucontrol
    ];

    services.xserver.desktopManager.plasma5 = {
      enable = true;
      enableQt4Support = true;
      phononBackend = "vlc";
    };

    services.xserver.displayManager.sddm = {
      enable = true;
    };
    
    hardware.pulseaudio.enable = true;
}
```

## Technical details

Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.81, NixOS, 19.09.1019.c5aabb0d603 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1019.c5aabb0d603"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72681
