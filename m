From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Plasma5: Use upstream xsession/wayland-session files
Date: Mon, 07 Oct 2019 15:20:03 +0000
Message-ID: <56988.c539064285@nixpkgs.nixlore.dev>
In-Reply-To: <56988@nixpkgs.nixlore.dev>
References: <56988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56988#issuecomment-539064285
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wayland session is failing with log (`~/.local/share/sddm/wayland-session.log`):
```
dbus-update-activation-environment: warning: error sending to systemd: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.systemd1 was not provided by any .service files
qt.qpa.plugin: Could not load the Qt platform plugin "wayland-org.kde.kwin.qpa" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-org.kde.kwin.qpa, wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, minimal, offscreen, vnc, xcb.

/nix/store/9mlxan56vpqk33ask109pgqjwbiwl9xl-plasma-workspace-5.16.5/bin/startplasmacompositor: line 283:  2352 Aborted                 (core dumped) /nix/store/xvrlykra01fj12929nwf8sjpn7mlfd1c-kwin-5.16.5-bin/bin/kwin_wayland --xwayland --libinput --exit-with-session=/nix/store/9mlxan56vpqk33ask109pgqjwbiwl9xl-plasma-workspace-5.16.5/libexec/startplasma
startplasmacompositor: Shutting down...
startplasmacompositor: Done.
```
