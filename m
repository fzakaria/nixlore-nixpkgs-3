From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] get xorg/x11 working on Darwin
Date: Thu, 26 Jun 2014 20:07:42 +0000
Message-ID: <3101.patch.5ea8497933da@nixpkgs.nixlore.dev>
In-Reply-To: <3101@nixpkgs.nixlore.dev>
References: <3101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3101/commits/5ea8497933da0dbee5fa5a31c97843e2c6baac17
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xfontsel/default.nix   |    2 +-
 pkgs/applications/misc/xlsfonts/default.nix   |    2 +-
 pkgs/applications/misc/xterm/default.nix      |    2 +-
 .../libraries/freeglut/default.nix            |   24 +-
 .../libraries/mesa-darwin/default.nix         |   62 +
 ...evel-max-texture-size-error-checking.patch |  147 ++
 ...const-force-glsl-extension-warning-i.patch |   33 +
 ..._EXT_framebuffer_sRGB-in-glPopAttrib.patch |   28 +
 ...-is-not-needed-with-CGLFlushDrawable.patch |   29 +
 ...void-heap-corruption-in-_glapi_table.patch |   28 +
 ...for-kCGLPFAOpenGLProfile-support-at-.patch |   40 +
 ...-error-reporting-if-CGLChoosePixelFo.patch |   30 +
 ...ors-in-choosing-the-pixel-format-to-.patch |   55 +
 ...e-Profile-usage-behind-a-testing-env.patch |   69 +
 .../patch-src-mapi-vgapi-Makefile.diff        |   11 +
 pkgs/servers/x11/quartz-wm/default.nix        |   27 +
 pkgs/servers/x11/quartz-wm/extern-patch.patch |   13 +
 .../x11/quartz-wm/no_title_crash.patch        |   25 +
 ...e-wait-for-the-server-thread-to-term.patch |   33 +
 ...0-sdksyms.sh-Use-CPPFLAGS-not-CFLAGS.patch |   40 +
 ...C-clipping-problem-in-miPaintWindow-.patch |  165 ++
 ...Revert-fb-changes-that-broke-XQuartz.patch |  316 ++++
 ...Revert-fb-changes-that-broke-XQuartz.patch |  230 +++
 ...iTrapezoids-and-miTriangles-routines.patch |  297 ++++
 .../servers/x11/xorg/darwin/bundle_main.patch |  118 ++
 .../darwin/dri/GL/internal/dri_interface.h    | 1409 +++++++++++++++++
 .../xorg/darwin/function-pointer-test.patch   |   46 +
 .../x11/xorg/darwin/private-extern.patch      |   12 +
 pkgs/servers/x11/xorg/darwin/stub.patch       |   80 +
 pkgs/servers/x11/xorg/default.nix             |  866 +++++-----
 .../x11/xorg/generate-expr-from-tarballs.pl   |    9 +-
 pkgs/servers/x11/xorg/overrides.nix           |  124 +-
 pkgs/servers/x11/xquartz/X11                  |   20 +
 pkgs/servers/x11/xquartz/default.nix          |  187 +++
 pkgs/servers/x11/xquartz/font_cache           |  240 +++
 .../org.nixos.xquartz.privileged_startx.plist |   23 +
 .../xquartz/org.nixos.xquartz.startx.plist    |   27 +
 pkgs/servers/x11/xquartz/patch_plist.rb       |   47 +
 pkgs/servers/x11/xquartz/privileged           |   43 +
 pkgs/servers/x11/xquartz/startx               |  232 +++
 pkgs/servers/x11/xquartz/system-fonts.nix     |   36 +
 pkgs/servers/x11/xquartz/xinitrc              |   40 +
 pkgs/top-level/all-packages.nix               |   41 +-
 pkgs/top-level/release.nix                    |   54 +-
 44 files changed, 4861 insertions(+), 501 deletions(-)
 create mode 100644 pkgs/development/libraries/mesa-darwin/default.nix
 create mode 100644 pkgs/development/libraries/mesa-darwin/patches/0003-mesa-fix-per-level-max-texture-size-error-checking.patch
 create mode 100644 pkgs/development/libraries/mesa-darwin/patches/0008-glsl-initialise-const-force-glsl-extension-warning-i.patch
 create mode 100644 pkgs/development/libraries/mesa-darwin/patches/0009-mesa-test-for-GL_EXT_framebuffer_sRGB-in-glPopAttrib.patch
 create mode 100644 pkgs/development/libraries/mesa-darwin/patches/0011-Apple-glFlush-is-not-needed-with-CGLFlushDrawable.patch
 create mode 100644 pkgs/development/libraries/mesa-darwin/patches/0012-glapi-Avoid-heap-corruption-in-_glapi_table.patch
 create mode 100644 pkgs/development/libraries/mesa-darwin/patches/0013-darwin-Fix-test-for-kCGLPFAOpenGLProfile-support-at-.patch
 create mode 100644 pkgs/development/libraries/mesa-darwin/patches/1001-appleglx-Improve-error-reporting-if-CGLChoosePixelFo.patch
 create mode 100644 pkgs/development/libraries/mesa-darwin/patches/1002-darwin-Write-errors-in-choosing-the-pixel-format-to-.patch
 create mode 100644 pkgs/development/libraries/mesa-darwin/patches/1003-darwin-Guard-Core-Profile-usage-behind-a-testing-env.patch
 create mode 100644 pkgs/development/libraries/mesa-darwin/patches/patch-src-mapi-vgapi-Makefile.diff
 create mode 100644 pkgs/servers/x11/quartz-wm/default.nix
 create mode 100644 pkgs/servers/x11/quartz-wm/extern-patch.patch
 create mode 100644 pkgs/servers/x11/quartz-wm/no_title_crash.patch
 create mode 100644 pkgs/servers/x11/xorg/darwin/0001-XQuartz-Ensure-we-wait-for-the-server-thread-to-term.patch
 create mode 100644 pkgs/servers/x11/xorg/darwin/5000-sdksyms.sh-Use-CPPFLAGS-not-CFLAGS.patch
 create mode 100644 pkgs/servers/x11/xorg/darwin/5001-Workaround-the-GC-clipping-problem-in-miPaintWindow-.patch
 create mode 100644 pkgs/servers/x11/xorg/darwin/5002-fb-Revert-fb-changes-that-broke-XQuartz.patch
 create mode 100644 pkgs/servers/x11/xorg/darwin/5003-fb-Revert-fb-changes-that-broke-XQuartz.patch
 create mode 100644 pkgs/servers/x11/xorg/darwin/5004-Use-old-miTrapezoids-and-miTriangles-routines.patch
 create mode 100644 pkgs/servers/x11/xorg/darwin/bundle_main.patch
 create mode 100644 pkgs/servers/x11/xorg/darwin/dri/GL/internal/dri_interface.h
 create mode 100644 pkgs/servers/x11/xorg/darwin/function-pointer-test.patch
 create mode 100644 pkgs/servers/x11/xorg/darwin/private-extern.patch
 create mode 100644 pkgs/servers/x11/xorg/darwin/stub.patch
 create mode 100755 pkgs/servers/x11/xquartz/X11
 create mode 100644 pkgs/servers/x11/xquartz/default.nix
 create mode 100755 pkgs/servers/x11/xquartz/font_cache
 create mode 100644 pkgs/servers/x11/xquartz/org.nixos.xquartz.privileged_startx.plist
 create mode 100644 pkgs/servers/x11/xquartz/org.nixos.xquartz.startx.plist
 create mode 100644 pkgs/servers/x11/xquartz/patch_plist.rb
 create mode 100755 pkgs/servers/x11/xquartz/privileged
 create mode 100755 pkgs/servers/x11/xquartz/startx
 create mode 100644 pkgs/servers/x11/xquartz/system-fonts.nix
 create mode 100755 pkgs/servers/x11/xquartz/xinitrc

[nixlore: this patch is 291448 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/misc/xfontsel/default.nix b/pkgs/applications/misc/xfontsel/default.nix
diff --git a/pkgs/applications/misc/xlsfonts/default.nix b/pkgs/applications/misc/xlsfonts/default.nix
diff --git a/pkgs/applications/misc/xterm/default.nix b/pkgs/applications/misc/xterm/default.nix
diff --git a/pkgs/development/libraries/freeglut/default.nix b/pkgs/development/libraries/freeglut/default.nix
diff --git a/pkgs/development/libraries/mesa-darwin/default.nix b/pkgs/development/libraries/mesa-darwin/default.nix
diff --git a/pkgs/development/libraries/mesa-darwin/patches/0003-mesa-fix-per-level-max-texture-size-error-checking.patch b/pkgs/development/libraries/mesa-darwin/patches/0003-mesa-fix-per-level-max-texture-size-error-checking.patch
diff --git a/pkgs/development/libraries/mesa-darwin/patches/0008-glsl-initialise-const-force-glsl-extension-warning-i.patch b/pkgs/development/libraries/mesa-darwin/patches/0008-glsl-initialise-const-force-glsl-extension-warning-i.patch
diff --git a/pkgs/development/libraries/mesa-darwin/patches/0009-mesa-test-for-GL_EXT_framebuffer_sRGB-in-glPopAttrib.patch b/pkgs/development/libraries/mesa-darwin/patches/0009-mesa-test-for-GL_EXT_framebuffer_sRGB-in-glPopAttrib.patch
diff --git a/pkgs/development/libraries/mesa-darwin/patches/0011-Apple-glFlush-is-not-needed-with-CGLFlushDrawable.patch b/pkgs/development/libraries/mesa-darwin/patches/0011-Apple-glFlush-is-not-needed-with-CGLFlushDrawable.patch
diff --git a/pkgs/development/libraries/mesa-darwin/patches/0012-glapi-Avoid-heap-corruption-in-_glapi_table.patch b/pkgs/development/libraries/mesa-darwin/patches/0012-glapi-Avoid-heap-corruption-in-_glapi_table.patch
diff --git a/pkgs/development/libraries/mesa-darwin/patches/0013-darwin-Fix-test-for-kCGLPFAOpenGLProfile-support-at-.patch b/pkgs/development/libraries/mesa-darwin/patches/0013-darwin-Fix-test-for-kCGLPFAOpenGLProfile-support-at-.patch
diff --git a/pkgs/development/libraries/mesa-darwin/patches/1001-appleglx-Improve-error-reporting-if-CGLChoosePixelFo.patch b/pkgs/development/libraries/mesa-darwin/patches/1001-appleglx-Improve-error-reporting-if-CGLChoosePixelFo.patch
diff --git a/pkgs/development/libraries/mesa-darwin/patches/1002-darwin-Write-errors-in-choosing-the-pixel-format-to-.patch b/pkgs/development/libraries/mesa-darwin/patches/1002-darwin-Write-errors-in-choosing-the-pixel-format-to-.patch
diff --git a/pkgs/development/libraries/mesa-darwin/patches/1003-darwin-Guard-Core-Profile-usage-behind-a-testing-env.patch b/pkgs/development/libraries/mesa-darwin/patches/1003-darwin-Guard-Core-Profile-usage-behind-a-testing-env.patch
diff --git a/pkgs/development/libraries/mesa-darwin/patches/patch-src-mapi-vgapi-Makefile.diff b/pkgs/development/libraries/mesa-darwin/patches/patch-src-mapi-vgapi-Makefile.diff
diff --git a/pkgs/servers/x11/quartz-wm/default.nix b/pkgs/servers/x11/quartz-wm/default.nix
diff --git a/pkgs/servers/x11/quartz-wm/extern-patch.patch b/pkgs/servers/x11/quartz-wm/extern-patch.patch
diff --git a/pkgs/servers/x11/quartz-wm/no_title_crash.patch b/pkgs/servers/x11/quartz-wm/no_title_crash.patch
diff --git a/pkgs/servers/x11/xorg/darwin/0001-XQuartz-Ensure-we-wait-for-the-server-thread-to-term.patch b/pkgs/servers/x11/xorg/darwin/0001-XQuartz-Ensure-we-wait-for-the-server-thread-to-term.patch
diff --git a/pkgs/servers/x11/xorg/darwin/5000-sdksyms.sh-Use-CPPFLAGS-not-CFLAGS.patch b/pkgs/servers/x11/xorg/darwin/5000-sdksyms.sh-Use-CPPFLAGS-not-CFLAGS.patch
diff --git a/pkgs/servers/x11/xorg/darwin/5001-Workaround-the-GC-clipping-problem-in-miPaintWindow-.patch b/pkgs/servers/x11/xorg/darwin/5001-Workaround-the-GC-clipping-problem-in-miPaintWindow-.patch
diff --git a/pkgs/servers/x11/xorg/darwin/5002-fb-Revert-fb-changes-that-broke-XQuartz.patch b/pkgs/servers/x11/xorg/darwin/5002-fb-Revert-fb-changes-that-broke-XQuartz.patch
diff --git a/pkgs/servers/x11/xorg/darwin/5003-fb-Revert-fb-changes-that-broke-XQuartz.patch b/pkgs/servers/x11/xorg/darwin/5003-fb-Revert-fb-changes-that-broke-XQuartz.patch
diff --git a/pkgs/servers/x11/xorg/darwin/5004-Use-old-miTrapezoids-and-miTriangles-routines.patch b/pkgs/servers/x11/xorg/darwin/5004-Use-old-miTrapezoids-and-miTriangles-routines.patch
diff --git a/pkgs/servers/x11/xorg/darwin/bundle_main.patch b/pkgs/servers/x11/xorg/darwin/bundle_main.patch
diff --git a/pkgs/servers/x11/xorg/darwin/dri/GL/internal/dri_interface.h b/pkgs/servers/x11/xorg/darwin/dri/GL/internal/dri_interface.h
diff --git a/pkgs/servers/x11/xorg/darwin/function-pointer-test.patch b/pkgs/servers/x11/xorg/darwin/function-pointer-test.patch
diff --git a/pkgs/servers/x11/xorg/darwin/private-extern.patch b/pkgs/servers/x11/xorg/darwin/private-extern.patch
diff --git a/pkgs/servers/x11/xorg/darwin/stub.patch b/pkgs/servers/x11/xorg/darwin/stub.patch
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
diff --git a/pkgs/servers/x11/xquartz/X11 b/pkgs/servers/x11/xquartz/X11
diff --git a/pkgs/servers/x11/xquartz/default.nix b/pkgs/servers/x11/xquartz/default.nix
diff --git a/pkgs/servers/x11/xquartz/font_cache b/pkgs/servers/x11/xquartz/font_cache
diff --git a/pkgs/servers/x11/xquartz/org.nixos.xquartz.privileged_startx.plist b/pkgs/servers/x11/xquartz/org.nixos.xquartz.privileged_startx.plist
diff --git a/pkgs/servers/x11/xquartz/org.nixos.xquartz.startx.plist b/pkgs/servers/x11/xquartz/org.nixos.xquartz.startx.plist
diff --git a/pkgs/servers/x11/xquartz/patch_plist.rb b/pkgs/servers/x11/xquartz/patch_plist.rb
diff --git a/pkgs/servers/x11/xquartz/privileged b/pkgs/servers/x11/xquartz/privileged
diff --git a/pkgs/servers/x11/xquartz/startx b/pkgs/servers/x11/xquartz/startx
diff --git a/pkgs/servers/x11/xquartz/system-fonts.nix b/pkgs/servers/x11/xquartz/system-fonts.nix
diff --git a/pkgs/servers/x11/xquartz/xinitrc b/pkgs/servers/x11/xquartz/xinitrc
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/5ea8497933da0dbee5fa5a31c97843e2c6baac17.patch
