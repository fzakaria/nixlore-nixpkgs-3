From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?"=D0=BA=D0=BE=D0=BD=D1=81=D1=82=D1=80=D1=83=D0=BA=D1=82=D0=BE?= =?utf-8?q?=D1=80_=D1=82=D0=B0=D0=B1=D0=BB=D0=B8=D1=86"_in_LibreOffice_Bas?= =?utf-8?q?e_table_designer_window_title?=
Date: Tue, 12 Dec 2017 13:02:26 +0000
Message-ID: <32596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32596
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The window title of the LibreOffice Base (the database application in that office suite) table designer contains Russian terms, even though neither the database nor my NixOS configuration refer to the Russian language in any way.

### Steps to reproduce

In a NixOS configured for German (Switzerland)
```nix
{ config, pkgs, ... }:

{
  # ...
  i18n = {
    consoleFont = "Lat2-Terminus16";
    consoleKeyMap = "de_CH-latin1";
    defaultLocale = "de_CH.UTF-8";
  };
  # ...
  services.xserver.layout = "ch,de";
  # ...
  services.xserver.localectlFix.enable = true;
  # ...
}
```

1. Launch **LibreOfficeDev Base**
    (`/run/current-system/sw/bin/sbase` &rarr; `/nix/store/10xqxd0rh3xs3hksy4063a9agk7jgx5k-libreoffice-5.2.6.2/bin/sbase`)
2. You are greeted with the Database wizard. Click the **Fertigstellen** button. (Probably "Finish" in English.)
3. You are prompted where to store the database. Choose a location and name, e.g. `/tmp/MyDB.odb`
4. Now you see the application's main window. It's title reads
   > MyDB.odb - LibreOfficeDev Base

   ![screenshot-base](https://user-images.githubusercontent.com/97746/33885817-c46e0a10-df44-11e7-8e8b-140a346220a9.png)

   In the **Aufgaben** section, click **Tabelle in der Entwurfsansicht erstellen&hellip;**
5. This opens a new window, the table designer

#### Expected

The table designer window title is in German (and _maybe_ some English).

#### Observed

The table designer window title reads
> MyDB.odb : Tabelle1 - LibreOfficeDev Base: конструктор таблиц

![screenshot-base-table-designer](https://user-images.githubusercontent.com/97746/33885864-ec25b5c6-df44-11e7-9603-d1155fba7b00.png)

("Tabelle" is German for "[database / spreadsheet] table", so that part is fine.)

"конструктор таблиц" **seems to be Russian** and to mean "table designer".

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.66, NixOS, 17.09.2281.b4a0c011e81 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2281.b4a0c011e81"`
 - channels(das-g): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32596
