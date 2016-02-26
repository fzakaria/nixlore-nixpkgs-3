From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorepeat module: init
Date: Fri, 26 Feb 2016 18:10:57 +0000
Message-ID: <13474.c189403202@nixpkgs.nixlore.dev>
In-Reply-To: <13474@nixpkgs.nixlore.dev>
References: <13474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13474#issuecomment-189403202
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice to understand why xset r and setkbdmap are reset.

X11 does that every time it thinks that input device has been hot-plugged, which tends to happen e.g. on system suspend, changing virtual consoles (these two depend heavily on kernel, drivers & hardware) and apparently on switching NixOS system configurations as well.

As far as I can tell, X11 devs think this is the expected behaviour, no matter how that breaks configurations that run `xset` or `setxkbmap` from their window manager init scripts. Which means these options must be either set in `xorg.conf` or Xorg's command line options or that the user must run something like `gnome-settings-daemon` that listens to hotplug events and immediately changes the defaults.
