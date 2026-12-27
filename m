From: "elianora" <elianora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages.evdi: Build fails due to missing drm_fb_helper.h
Date: Sun, 27 Dec 2026 07:28:59 +0000
Message-ID: <606937.c8114862975@nixpkgs.nixlore.dev>
In-Reply-To: <606937@nixpkgs.nixlore.dev>
References: <606937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606937#issuecomment-8114862975
X-GitHub-Login: elianora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227072859.zOZB2Lo45YalsMk1TdY3aBRBRxouLrV4dk4WvfuqPuU@z>

Upon further research, looking into the v1.15.1 tag of the upstream project, no release compatible with 7.4 has been made yet, but the code that fixes this issue is in the main branch. I can't figure out how to actually override the patches to stick, as no matter what I do it seems to use the old version when I use `overrideAttrs` on `config.book.kernelPackages.evdi`.

I attempted this:
```nix
config.boot.extraModulePackages = [
  (config.boot.kernelPackages.evdi.overrideAttrs (finalAttrs: previousAttrs: {
    patches = previousAttrs.patches ++ [
      ./replace-includes.patch
    ];
  }))
];
```
With this patch:
```patch
--- a/module/evdi_drm_drv.h
+++ b/module/evdi_drm_drv.h
@@ -36,7 +36,7 @@
 #include <drm/drm_rect.h>
 #include <drm/drm_gem.h>
 #include <drm/drm_framebuffer.h>
-#include <drm/drm_fb_helper.h>
+#include <drm/clients/drm_fbdev_helper.h>

 #include "evdi_debug.h"
 #include "tests/evdi_test.h"
--- a/module/evdi_fb.c
+++ b/module/evdi_fb.c
@@ -19,7 +19,7 @@
 #endif
 #include <drm/drm_crtc.h>
 #include <drm/drm_crtc_helper.h>
-#include <drm/drm_fb_helper.h>
+#include <drm/clients/drm_fbdev_helper.h>
 #include <drm/drm_atomic.h>
 #include <drm/drm_print.h>
 #ifdef EVDI_HAVE_ATOMIC_DIRTYFB
```
Which should theoretically fix the issue, but it still complains about not being able to include `drm/drm_fb_helper`. I suspect this is merely me not understanding how to properly override the derivation in my case.

I also tried overriding the `src` and `version` attributes using `overrideAttrs` to point to the latest commit to main in the evdi repository, but my system still tries to use 1.15.1 for some reason I cannot decipher.

EDIT:
I have since realized I was trying to install the `displaylink` package, which uses `makeLibraryPath` to pull in `linuxPackages.evdi` [here](https://github.com/NixOS/nixpkgs/blob/a70507a5bf7d2cf17e49402ec3da4471a4d2867d/pkgs/by-name/di/displaylink/package.nix#L22). I'm not completely sure how to properly override the `linuxPackages.evdi` package via an overlay in both the kernel modules and the system packages, so I am just going to accept this will likely not work until the `evdi` repository creates a release and nixpkgs is updated.

EDIT 2:
For anyone running into the same issue and trying to override the kernel module packages like I am, the `boot.initrd.kernelModules` array with `"evdi"` inside of it was causing it to continue to try to build the 1.15.1 version.
