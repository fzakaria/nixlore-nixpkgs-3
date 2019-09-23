From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxqt-config-monitor is not working
Date: Mon, 23 Sep 2019 18:38:11 +0000
Message-ID: <69315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69315
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

LXQt monitor configuration tool is not working on my NixOS unstable system running the LXQt desktop environment. I am getting the following error:

```
$ lxqt-config-monitor
 (0x7ffd393f0e60) Warning: Failed to request backend: "org.freedesktop.DBus.Error.Spawn.ChildSignaled" : "Process org.kde.KScreen received signal 6"
 (0x7ffd393f0e60) Debug: Connecting to KScreen...
 (0x7ffd393f0e60) Debug: Error: Config is invalid, probably backend couldn't load
```

And the journal has the following messages:
```
Sep 23 15:27:25 romildo dbus-daemon[1900]: [session uid=1000 pid=1900] Activating service name='org.kde.KScreen' requested by ':1.31' (uid=1000 pid=2094 comm="/run/current-system/sw/bin/lxqt-config-monitor " labe
l="kernel")
Sep 23 15:27:25 romildo org.kde.KScreen[1900]: qt.qpa.xcb: could not connect to display
Sep 23 15:27:25 romildo org.kde.KScreen[1900]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
Sep 23 15:27:25 romildo org.kde.KScreen[1900]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
Sep 23 15:27:25 romildo org.kde.KScreen[1900]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, minimal, offscreen, vnc, xcb.
Sep 23 15:27:25 romildo systemd[1]: Created slice system-systemd\x2dcoredump.slice.
Sep 23 15:27:25 romildo systemd[1]: Started Process Core Dump (PID 2099/UID 0).
Sep 23 15:27:26 romildo dbus-daemon[1900]: [session uid=1000 pid=1900] Activated service 'org.kde.KScreen' failed: Process org.kde.KScreen received signal 6
Sep 23 15:27:26 romildo systemd-coredump[2100]: Process 2098 (.kscreen_backen) of user 1000 dumped core.
Sep 23 15:27:26 romildo systemd[1]: systemd-coredump@0-2099-0.service: Succeeded.
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0, NixOS, 20.03.git.0e5b16f (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-20.03pre193781.d484f2b7fc0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69315
