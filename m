From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mutter eglstreams
Date: Wed, 27 Nov 2019 05:33:25 +0000
Message-ID: <70295.c558936554@nixpkgs.nixlore.dev>
In-Reply-To: <70295@nixpkgs.nixlore.dev>
References: <70295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70295#issuecomment-558936554
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As long as the PR was tested on these commits with this config
> * https://discourse.nixos.org/t/need-gnome-3-tester-for-nvidia-eglstream-support/2904/2?u=worldofpeace

Yes.

> I don't think the firefox package in nixpkgs supports wayland yet.

We have a `firefox-wayland` package which is what I tried, but since it’s a thin wrapper around `firefox` it’s possible that it’s still not built with the right options.

Also I’ve noticed these messages from `journalctl --user -b 0 -t gnome-shell`:

```
gnome-shell[2106]: xwayland glamor: GBM backend (default) is not available
gnome-shell[2106]: Missing Wayland requirements for glamor GBM backend
gnome-shell[2106]: glamor: 'wl_eglstream_display' not supported
gnome-shell[2106]: Missing Wayland requirements for glamor EGLStream backend
gnome-shell[2106]: Failed to initialize glamor, falling back to sw
```

`xdpyinfo` does not show the `GLX` extension, and GLX applications fail to start.
