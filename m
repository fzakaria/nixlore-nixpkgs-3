From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vaapi won't work with intel hd graphics
Date: Mon, 22 Oct 2018 04:40:31 +0000
Message-ID: <48807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48807
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using (just updated) Nixos 18.09, but I can't get vaapi driver running.

I have added following packages:
glxinfo vaapiIntel libva-utils libva-full vaapi-intel-hybrid

final goal would be to get accelerated video in chromium or firefox but for now I can't get past the basics:

> $ vainfo
> libva info: VA-API version 1.1.0
> libva info: va_getDriverName() returns 0
> libva info: Trying to open /run/opengl-driver/lib/dri/i965_drv_video.so
> libva info: Trying to open /usr/lib/dri/i965_drv_video.so
> libva info: Trying to open /usr/lib32/dri/i965_drv_video.so
> libva info: va_openDriver() returns -1
> vaInitialize failed with error code -1 (unknown libva error),exit

In which package is this i965_drv_video.so hidden?

I have a 5. gen Intel gpu so should not that been the right driver:
https://github.com/intel/media-driver

is that missing in nixos at the moment?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48807
