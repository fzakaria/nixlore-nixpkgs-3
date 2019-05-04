From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome3.gnome-boxes fails to launch vm
Date: Sat, 04 May 2019 03:04:28 +0000
Message-ID: <60908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60908
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`gnome-boxes` is failing to launch my virtual machines on my NixOS unstable system:

```
$ gnome-boxes &
[1] 3518

(gnome-boxes:3518): Gtk-WARNING **: 23:58:07.576: GtkFlowBox with a model will ignore sort and filter functions

(gnome-boxes:3518): Gtk-WARNING **: 23:58:07.577: GtkListBox with a model will ignore sort and filter functions

(gnome-boxes:3518): Boxes-WARNING **: 23:58:11.477: machine.vala:633: Failed to start Fedora-Xfce-Live-x86_64-29-20181029: Unable to start domain: internal error: qemu unexpectedly closed the monitor: 2019-05-04 02:58:11.434+0000: Domain id=3 is tainted: host-cpu
gbm: failed to open any driver (search paths /run/opengl-driver/lib/dri)
gbm: Last dlopen error: /run/opengl-driver/lib/dri/i965_dri.so: cannot open shared object file: No such file or directory
failed to load driver: i965
gbm: failed to open any driver (search paths /run/opengl-driver/lib/dri)
gbm: Last dlopen error: /run/opengl-driver/lib/dri/kms_swrast_dri.so: cannot open shared object file: No such file or directory
failed to load driver: kms_swrast
gbm: failed to open any driver (search paths /run/opengl-driver/lib/dri)
gbm: Last dlopen error: /run/opengl-driver/lib/dri/swrast_dri.so: cannot open shared object file: No such file or directory
failed to load swrast driver
2019-05-04T02:58:11.475275Z qemu-system-x86_64: egl: gbm_create_device failed
2019-05-04T02:58:11.475326Z qemu-system-x86_64: Failed to initialize EGL render node for SPICE GL
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.10, NixOS, 19.09pre177651.aeb464dfd37 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre178260.190727db4ea"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60908
