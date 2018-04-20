From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Godot-3.0.2 fails to start
Date: Fri, 20 Apr 2018 03:44:42 +0000
Message-ID: <39180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39180
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Godot fails to start with following error message:
```
ERROR: initialize: Condition ' !fbc ' is true. returned: ERR_UNCONFIGURED
   At: platform/x11/context_gl_x11.cpp:121.
ALSA ERR: Invalid argument
ERROR: init: Condition ' status < 0 ' is true. returned: ERR_CANT_OPEN
   At: drivers/alsa/audio_driver_alsa.cpp:114.
ERROR: initialize: AudioDriverManager: all drivers failed, falling back to dummy driver
   At: servers/audio_server.cpp:153.
ERROR: initialize: Condition ' x11_window == 0 ' is true. returned: ERR_UNAVAILABLE
   At: platform/x11/os_x11.cpp:340.
```
### Steps to reproduce

run `godot` from terminal emulator.

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.33, NixOS, 18.09pre135256.6c064e6b1f3 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos, nixpkgs, unstable-small-18.09pre137207.92f0d31b949"`
 - channels(nek0): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39180
