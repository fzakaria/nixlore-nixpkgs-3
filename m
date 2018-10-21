From: "nergdron" <nergdron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cadence pkg missing many commands
Date: Sun, 21 Oct 2018 18:12:31 +0000
Message-ID: <48790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48790
X-GitHub-Login: nergdron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
the cadence package is supposed to provide a bunch of commands which it uses to manage your environment:

```
$ ls -lh .nix-profile/bin/cadence*
lrwxrwxrwx 1 tessa tessa 63 Dec 31  1969 .nix-profile/bin/cadence -> /nix/store/jfgg3jjfdmnq6sdjjhdx02ivpcc3r7iq-cadence/bin/cadence
lrwxrwxrwx 1 tessa tessa 76 Dec 31  1969 .nix-profile/bin/cadence-aloop-daemon -> /nix/store/jfgg3jjfdmnq6sdjjhdx02ivpcc3r7iq-cadence/bin/cadence-aloop-daemon
lrwxrwxrwx 1 tessa tessa 73 Dec 31  1969 .nix-profile/bin/cadence-jackmeter -> /nix/store/jfgg3jjfdmnq6sdjjhdx02ivpcc3r7iq-cadence/bin/cadence-jackmeter
lrwxrwxrwx 1 tessa tessa 76 Dec 31  1969 .nix-profile/bin/cadence-jacksettings -> /nix/store/jfgg3jjfdmnq6sdjjhdx02ivpcc3r7iq-cadence/bin/cadence-jacksettings
lrwxrwxrwx 1 tessa tessa 68 Dec 31  1969 .nix-profile/bin/cadence-logs -> /nix/store/jfgg3jjfdmnq6sdjjhdx02ivpcc3r7iq-cadence/bin/cadence-logs
lrwxrwxrwx 1 tessa tessa 74 Dec 31  1969 .nix-profile/bin/cadence-pulse2jack -> /nix/store/jfgg3jjfdmnq6sdjjhdx02ivpcc3r7iq-cadence/bin/cadence-pulse2jack
lrwxrwxrwx 1 tessa tessa 78 Dec 31  1969 .nix-profile/bin/cadence-pulse2loopback -> /nix/store/jfgg3jjfdmnq6sdjjhdx02ivpcc3r7iq-cadence/bin/cadence-pulse2loopback
lrwxrwxrwx 1 tessa tessa 70 Dec 31  1969 .nix-profile/bin/cadence-render -> /nix/store/jfgg3jjfdmnq6sdjjhdx02ivpcc3r7iq-cadence/bin/cadence-render
lrwxrwxrwx 1 tessa tessa 77 Dec 31  1969 .nix-profile/bin/cadence-session-start -> /nix/store/jfgg3jjfdmnq6sdjjhdx02ivpcc3r7iq-cadence/bin/cadence-session-start
lrwxrwxrwx 1 tessa tessa 76 Dec 31  1969 .nix-profile/bin/cadence-xycontroller -> /nix/store/jfgg3jjfdmnq6sdjjhdx02ivpcc3r7iq-cadence/bin/cadence-xycontroller
```

however many of those are missing from the actual install folder, and so cadence fails to run correctly:
```
$ cadence-pulse2jack 
/nix/store/1c4zshbxizcsvyj46fwf5jj10h41wf6i-python3-3.6.6/bin/python3.6m: can't open file '/nix/store/jfgg3jjfdmnq6sdjjhdx02ivpcc3r7iq-cadence/share/cadence/src/cadence-pulse2jack.py': [Errno 2] No such file or directory
$ ls /nix/store/jfgg3jjfdmnq6sdjjhdx02ivpcc3r7iq-cadence/share/cadence/src/
cadence_aloop_daemon.py   resources_rc.py                 ui_catarina_removeport.py
cadence.py                shared_cadence.py               ui_catarina_renamegroup.py
cadence_session_start.py  shared_canvasjack.py            ui_catarina_renameport.py
canvaspreviewframe.py     shared.py                       ui_catia.py
catarina.py               shared_settings.py              ui_claudia_createroom.py
catia.py                  systray.py                      ui_claudia_launcher_app.py
claudia_database.py       ui_cadence.py                   ui_claudia_launcher.py
claudia_launcher.py       ui_cadence_rwait.py             ui_claudia_projectname.py
claudia.py                ui_cadence_tb_a2j.py            ui_claudia_projectproperties.py
clickablelabel.py         ui_cadence_tb_alsa.py           ui_claudia.py
jacklib_helpers.py        ui_cadence_tb_jack.py           ui_claudia_runcustom.py
jacklib.py                ui_cadence_tb_pa.py             ui_claudia_studiolist.py
jacksettings.py           ui_catarina_addgroup.py         ui_claudia_studioname.py
logs.py                   ui_catarina_addport.py          ui_logs.py
patchcanvas.py            ui_catarina_connectports.py     ui_render.py
patchcanvas_theme.py      ui_catarina_disconnectports.py  ui_settings_app.py
__pycache__               ui_catarina.py                  ui_settings_jack.py
render.py                 ui_catarina_removegroup.py
```

### Steps to reproduce
nix-env -i cadence && cadence-pulse2jack

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0-10-generic, Pop!_OS, 18.10`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(tessa): `"nixpkgs-19.03pre155081.1da78d0df15"`
 - nixpkgs: `/home/tessa/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48790
