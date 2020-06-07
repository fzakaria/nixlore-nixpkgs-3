From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Plasma5: Use upstream xsession/wayland-session files
Date: Sun, 07 Jun 2020 16:59:06 +0000
Message-ID: <56988.c640248307@nixpkgs.nixlore.dev>
In-Reply-To: <56988@nixpkgs.nixlore.dev>
References: <56988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56988#issuecomment-640248307
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've "rebased"(copied from the source tree in my `/etc/nixos` then modified it) this pr and ,while the "plasma" session work perfectly(it even seem faster,probably by skipping all of our custom init) "plasmawayland" still crashes with:
```
giu 07 18:41:16 nixos xsession[28941]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
giu 07 18:41:16 nixos xsession[28941]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
giu 07 18:41:16 nixos xsession[28941]: Available platform plugins are: wayland-org.kde.kwin.qpa, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, xcb.

```
in the journal.
Weird that a wayland session still look for xcb.
