From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone broken
Date: Fri, 10 Apr 2020 07:20:27 +0000
Message-ID: <84488.c611913823@nixpkgs.nixlore.dev>
In-Reply-To: <84488@nixpkgs.nixlore.dev>
References: <84488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84488#issuecomment-611913823
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Michael Raskin <notifications@github.com> writes:
> Hm. Does Linphone from `master` or unstable compile and work fine?

$ nix build -f channel:nixos-unstable linphone

ok, it does build on unstable

but running it crashes:

$ result/bin/linphone
qt.qpa.xcb: could not connect to display
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstallin
g the application may fix this problem.
Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite
-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
Aborted (core dumped)
