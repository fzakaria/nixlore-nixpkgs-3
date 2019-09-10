From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Tue, 10 Sep 2019 18:45:19 +0000
Message-ID: <65399.c530069419@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-530069419
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not certain which parts of this report are related to this issue:
I followed the nixos-unstable channel to e19054ab3cd5b7cc9a01d0efc71c8fe310541065

I have `kdenlive` among my `systemPackages`; after the update, running `kdenlive` from a Konsole window results in hundreds of warnings and "Unknown asset" lines followed by a segfault. I can launch kdenlive from the menu. It starts and seems to work, but rendering a video fails with this error log:

```
Rendering of /home/acowley/Videos/bloop.mp4 crashed

qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found. This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem. Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, minimal, offscreen, vnc, xcb, wayland-org.kde.kwin.qpa.
```

Usually I start `kdenlive` from the terminal so I see all its gory log output, but I don't know how to reveal that when starting it from the launcher. This latter error looks like a helper executable not being wrapped, but I do not know which executable that might be.
