From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unable to run Sway: "failed to load driver"
Date: Wed, 17 May 2017 21:46:06 +0000
Message-ID: <25871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25871
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hi :) I don't know if I'm doing something wrong or if it's a bug but I can't run the Sway wayland compositor from my tty. I'm on a fresh nixos install, without X. Here is the output of `$ sway --debug`:

```
05/17/17 23:12:03 - [main.c:46] [wlc] logind: session control granted
05/17/17 23:12:03 - [main.c:46] [wlc] Running on vt 1 (fd 0)
05/17/17 23:12:03 - [main.c:44] [wlc] Failed to open X11 display
gbm: failed to open any driver (search paths /run/opengl-driver/lib/dri)
gbm: Last dlopen error: /run/opengl-driver/lib/dri/i965_dri.so: cannot open shared object file: No such file or directory
failed to load driver: i965
gbm: failed to open any driver (search paths /run/opengl-driver/lib/dri)
gbm: Last dlopen error: /run/opengl-driver/lib/dri/kms_swrast_dri.so: cannot open shared object file: No such file or directory
failed to load driver: kms_swrast
gbm: failed to open any driver (search paths /run/opengl-driver/lib/dri)
gbm: Last dlopen error: /run/opengl-driver/lib/dri/swrast_dri.so: cannot open shared object file: No such file or directory
failed to load swrast driver
05/17/17 23:12:03 - [main.c:44] [wlc] gbm_create_device failed
05/17/17 23:12:03 - [main.c:46] [wlc] Closed drm
05/17/17 23:12:03 - [main.c:44] [wlc] Could not initialize any backend
05/17/17 23:12:03 - [main.c:42] [wlc] Failed to init compositor
05/17/17 23:12:03 - [main.c:46] [wlc] Parent exit (1945)
05/17/17 23:12:03 - [main.c:46] [wlc] Restoring vt 1 (0x4) (fd 0)
```

### Steps to reproduce

```
$ nix-env -i sway
```
reboot, login in a tty, then:
```
$ sway --debug
```


## Technical details

* System: 17.03.1152.22da5d0246 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.1152.22da5d0246"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25871
