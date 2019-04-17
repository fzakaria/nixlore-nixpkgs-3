From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome Documents & Books package is broken in 19.03
Date: Wed, 17 Apr 2019 21:33:34 +0000
Message-ID: <59797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59797
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It doesn't start.  crashes with the following log in `journald`

```
Apr 17 23:32:24 t430s .gnome-document[9909]: JS LOG: Can't find a valid getting started PDF document
Apr 17 23:32:24 t430s .gnome-document[9909]: JS ERROR: TypeError: Application.modeController is null
                                             _init@resource:///org/gnome/Documents/js/notifications.js:189:9
                                             wrapper@resource:///org/gnome/gjs/modules/_legacy.js:82:22
                                             _Base.prototype._construct@resource:///org/gnome/gjs/modules/_legacy.js:18:5
                                             newClass@resource:///org/gnome/gjs/modules/_legacy.js:114:32
                                             _init@resource:///org/gnome/Documents/js/notifications.js:345:38
                                             wrapper@resource:///org/gnome/gjs/modules/_legacy.js:82:22
                                             _createWindow@resource:///org/gnome/Documents/js/application.js:420:31
                                             wrapper@resource:///org/gnome/gjs/modules/_legacy.js:82:22
                                             vfunc_activate@resource:///org/gnome/Documents/js/application.js:475:13
                                             wrapper@resource:///org/gnome/gjs/modules/_legacy.js:82:22
                                             main@resource:///org/gnome/Documents/js/main.js:48:12
                                             run@resource:///org/gnome/gjs/modules/package.js:225:12
                                             @/nix/store/20p8aq1ccya0s50jsnl4w6np32abn68m-gnome-documents-3.30.0/bin/.gnome-documents-wrapped:6:1

```


### Steps to reproduce

```
$ gnome-documents
$ journalctl -xef
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59797
