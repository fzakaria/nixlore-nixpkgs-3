From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen tearing with DRI3 enabled on Intel
Date: Sat, 19 Dec 2020 10:38:21 +0000
Message-ID: <19231.c748455639@nixpkgs.nixlore.dev>
In-Reply-To: <19231@nixpkgs.nixlore.dev>
References: <19231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19231#issuecomment-748455639
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding TearFree for the newer `modesetting` driver:
- Upstream issue: https://gitlab.freedesktop.org/xorg/xserver/-/issues/244
- Upstream MR: https://gitlab.freedesktop.org/xorg/xserver/-/merge_requests/24
  - Rebased patches for xorg-server-1.20.9: https://gitlab.freedesktop.org/vliaskov/xserver/-/commit/18be004ad18b8a33e5854c08ab2ea023f34890b6

So there is some progress being made but I doubt the patches will be merged anytime soon. Though overriding xorg-server to apply the patches could be a viable solution for the meantime.

@rnhmjoj's idea also sounds good. The last xf86-video-intel release is currently 5 years old ([list](https://gitlab.freedesktop.org/xorg/driver/xf86-video-intel/-/tags)) but apparently there is still quite some activity in the [master](https://gitlab.freedesktop.org/xorg/driver/xf86-video-intel/-/commits/master) branch.

Other solutions could be using a compositor for X11 or switching to Wayland(+XWayland).
