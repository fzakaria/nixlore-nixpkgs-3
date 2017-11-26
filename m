From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM crashes with `nixos kernel: QQmlThread[2129]: segfault at 0 ip 00007fb27bef93ea sp 00007fb2622494b0 error 4 in libQt5Qml.so.5.9.1[7fb27bdec000+3e0000]`
Date: Sun, 26 Nov 2017 11:13:05 +0000
Message-ID: <32072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32072
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When booting into upgraded system, I was welcomed by an empty black nonresponisive screen on vt7 with single white underscore in the top left corner. Instead, I was expecting SDDM to start there. I was able to switch to vt1 and rescue the system from there.

I "resolved" this by switching from `services.xserver.displayManager.sddm.enable` to `services.xserver.displayManager.lightdm.enable = true`.

### Steps to reproduce

Happens on every reboot.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.65, NixOS, 18.03pre121253.2f1a818d00 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre121253.2f1a818d00"`
 - channels(jdanek): `"nixos-18.03pre121253.2f1a818d00"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs
```

`journalctl -xe` provides this information, which seems to be the cause of my problem

```
-- Startup of the manager took 10714 microseconds.
Nov 26 11:36:20 nixos systemd[1]: Started User Manager for UID 175.
-- Subject: Unit user@175.service has finished start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit user@175.service has finished starting up.
-- 
-- The start-up result is done.
Nov 26 11:36:20 nixos sddm[2088]: Greeter session started successfully
Nov 26 11:36:20 nixos sddm-greeter[2123]: High-DPI autoscaling not Enabled
Nov 26 11:36:20 nixos sddm-greeter[2123]: Loading theme configuration from "/run/current-system/sw/share/sddm/themes/breeze/theme.conf"
Nov 26 11:36:20 nixos sddm-greeter[2123]: Reading from "/nix/store/z8i5446rlkbhl1bvdsibzp07q7xqjlgz-desktops/plasma5.desktop"
Nov 26 11:36:20 nixos sddm-greeter[2123]: Reading from "/nix/store/z8i5446rlkbhl1bvdsibzp07q7xqjlgz-desktops/xterm.desktop"
Nov 26 11:36:20 nixos sddm-greeter[2123]: inotify_add_watch("/usr/share/wayland-sessions") failed: "No such file or directory"
Nov 26 11:36:20 nixos sddm-greeter[2123]: Connected to the daemon.
Nov 26 11:36:20 nixos sddm[2088]: Message received from greeter: Connect
Nov 26 11:36:20 nixos sddm-greeter[2123]: Loading file:///run/current-system/sw/share/sddm/themes/breeze/Main.qml...
Nov 26 11:36:20 nixos sddm-greeter[2123]: QObject: Cannot create children for a parent that is in a different thread.
                                          (Parent is SDDM::GreeterApp(0x7fff56858ef0), parent's thread is QThread(0x24b5620), current thread is QThread(0x2515ea0)
Nov 26 11:36:20 nixos sddm-greeter[2123]: QObject: Cannot create children for a parent that is in a different thread.
                                          (Parent is SDDM::GreeterApp(0x7fff56858ef0), parent's thread is QThread(0x24b5620), current thread is QThread(0x2515ea0)
Nov 26 11:36:20 nixos sddm-greeter[2123]: QObject: Cannot create children for a parent that is in a different thread.
                                          (Parent is SDDM::GreeterApp(0x7fff56858ef0), parent's thread is QThread(0x24b5620), current thread is QThread(0x2515ea0)
Nov 26 11:36:20 nixos sddm-greeter[2123]: QObject: Cannot create children for a parent that is in a different thread.
                                          (Parent is SDDM::GreeterApp(0x7fff56858ef0), parent's thread is QThread(0x24b5620), current thread is QThread(0x2515ea0)
Nov 26 11:36:20 nixos sddm-greeter[2123]: QObject::installEventFilter(): Cannot filter events for objects in a different thread.
Nov 26 11:36:20 nixos sddm-greeter[2123]: QObject: Cannot create children for a parent that is in a different thread.
                                          (Parent is SDDM::GreeterApp(0x7fff56858ef0), parent's thread is QThread(0x24b5620), current thread is QThread(0x2515ea0)
Nov 26 11:36:20 nixos kernel: QQmlThread[2129]: segfault at 0 ip 00007fb27bef93ea sp 00007fb2622494b0 error 4 in libQt5Qml.so.5.9.1[7fb27bdec000+3e0000]
Nov 26 11:36:20 nixos sddm-helper[2104]: [PAM] Closing session
Nov 26 11:36:20 nixos sddm-helper[2104]: [PAM] Ended.
Nov 26 11:36:20 nixos sddm[2088]: Auth: sddm-helper exited with 11
Nov 26 11:36:20 nixos sddm[2088]: Greeter stopped.
Nov 26 11:36:20 nixos systemd-logind[1170]: Removed session c2.
-- Subject: Session c2 has been terminated
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- Documentation: https://www.freedesktop.org/wiki/Software/systemd/multiseat
```

I will be happy to provide more debugging information if specifically asked.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32072
