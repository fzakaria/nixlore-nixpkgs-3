From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xf86inputlibinput: Split dev output
Date: Mon, 27 Nov 2017 13:31:40 +0000
Message-ID: <30888.c347182029@nixpkgs.nixlore.dev>
In-Reply-To: <30888@nixpkgs.nixlore.dev>
References: <30888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30888#issuecomment-347182029
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke Xfce in `nixos-unstable`: https://github.com/NixOS/nixpkgs/blob/a131ab23e2398ed972321596466a76e6230a0f6d/pkgs/desktops/xfce/core/xfce4-settings.nix#L39
```
make[4]: Entering directory '/tmp/nix-build-xfce4-settings-4.12.1.drv-0/xfce4-settings-4.12.1/dialogs/keyboard-settings'
  CC       xfce4_keyboard_settings-main.o
  CC       xfce4_keyboard_settings-xfce-keyboard-settings.o
  CC       xfce4_keyboard_settings-command-dialog.o
  CCLD     xfce4-keyboard-settings
  ITMRG  xfce-keyboard-settings.desktop
make[4]: Leaving directory '/tmp/nix-build-xfce4-settings-4.12.1.drv-0/xfce4-settings-4.12.1/dialogs/keyboard-settings'
make[3]: Leaving directory '/tmp/nix-build-xfce4-settings-4.12.1.drv-0/xfce4-settings-4.12.1/dialogs/keyboard-settings'
Making all in mouse-settings
make[3]: Entering directory '/tmp/nix-build-xfce4-settings-4.12.1.drv-0/xfce4-settings-4.12.1/dialogs/mouse-settings'
make  all-am
make[4]: Entering directory '/tmp/nix-build-xfce4-settings-4.12.1.drv-0/xfce4-settings-4.12.1/dialogs/mouse-settings'
  CC       xfce4_mouse_settings-main.o
main.c:40:38: fatal error: xorg/libinput-properties.h: No such file or directory
 #include <xorg/libinput-properties.h>
                                      ^
compilation terminated.
make[4]: *** [Makefile:631: xfce4_mouse_settings-main.o] Error 1
make[4]: Leaving directory '/tmp/nix-build-xfce4-settings-4.12.1.drv-0/xfce4-settings-4.12.1/dialogs/mouse-settings'
make[3]: *** [Makefile:510: all] Error 2
make[3]: Leaving directory '/tmp/nix-build-xfce4-settings-4.12.1.drv-0/xfce4-settings-4.12.1/dialogs/mouse-settings'
make[2]: *** [Makefile:493: all-recursive] Error 1
make[2]: Leaving directory '/tmp/nix-build-xfce4-settings-4.12.1.drv-0/xfce4-settings-4.12.1/dialogs'
make[1]: *** [Makefile:547: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-xfce4-settings-4.12.1.drv-0/xfce4-settings-4.12.1'
make: *** [Makefile:479: all] Error 2
builder for ‘/nix/store/njgrg5hwjx94j1rzv23nfanala95kpwr-xfce4-settings-4.12.1.drv’ failed with exit code 2
error: build of ‘/nix/store/njgrg5hwjx94j1rzv23nfanala95kpwr-xfce4-settings-4.12.1.drv’ failed
```
