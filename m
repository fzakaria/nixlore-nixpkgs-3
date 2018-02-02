From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] buildLinux: Add more overrides
Date: Fri, 02 Feb 2018 09:30:01 +0000
Message-ID: <34351.c362533550@nixpkgs.nixlore.dev>
In-Reply-To: <34351@nixpkgs.nixlore.dev>
References: <34351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34351#issuecomment-362533550
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A linuxPackages_4_15.virtualboxGuestAdditions` fails on master (but virtualbox succeeds)
```
=== Building 'vboxvideo' module ===
make[1]: Entering directory '/tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo'
make V= CONFIG_MODULE_SIG= -C /nix/store/ganihdijy50pgqxpqmlwlk9alikv9nf0-linux-4.15-dev/lib/modules/4.15.0/build SUBDIRS=/tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo SRCROOT=/tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo -j4 modules
make[2]: Entering directory '/nix/store/ganihdijy50pgqxpqmlwlk9alikv9nf0-linux-4.15-dev/lib/modules/4.15.0/build'
  CC [M]  /tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo/hgsmi_base.o
  CC [M]  /tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo/modesetting.o
  CC [M]  /tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo/vbox_drv.o
  CC [M]  /tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo/vbox_fb.o
  CC [M]  /tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo/vbox_irq.o
  CC [M]  /tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo/vbox_main.o
  CC [M]  /tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo/vbox_mode.o
  CC [M]  /tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo/vbox_ttm.o
/tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo/vbox_mode.c: In function 'vbox_best_single_encoder':
/tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo/vbox_mode.c:400:43: warning: passing argument 2 of 'drm_encoder_find' makes pointer from integer without a cast [-Wint-conversion]
   return drm_encoder_find(connector->dev, enc_id);
                                           ^~~~~~
In file included from /tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo/vbox_drv.h:62:0,
                 from /tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo/vbox_mode.c:35:
/nix/store/ganihdijy50pgqxpqmlwlk9alikv9nf0-linux-4.15-dev/lib/modules/4.15.0/source/include/drm/drm_encoder.h:217:35: note: expected 'struct drm_file *' but argument is of type 'int'
 static inline struct drm_encoder *drm_encoder_find(struct drm_device *dev,
                                   ^~~~~~~~~~~~~~~~
/tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo/vbox_mode.c:400:10: error: too few arguments to function 'drm_encoder_find'
   return drm_encoder_find(connector->dev, enc_id);
          ^~~~~~~~~~~~~~~~
In file included from /tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo/vbox_drv.h:62:0,
                 from /tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo/vbox_mode.c:35:
/nix/store/ganihdijy50pgqxpqmlwlk9alikv9nf0-linux-4.15-dev/lib/modules/4.15.0/source/include/drm/drm_encoder.h:217:35: note: declared here
 static inline struct drm_encoder *drm_encoder_find(struct drm_device *dev,
                                   ^~~~~~~~~~~~~~~~
make[5]: *** [/nix/store/ganihdijy50pgqxpqmlwlk9alikv9nf0-linux-4.15-dev/lib/modules/4.15.0/source/scripts/Makefile.build:316: /tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo/vbox_mode.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/ganihdijy50pgqxpqmlwlk9alikv9nf0-linux-4.15-dev/lib/modules/4.15.0/source/Makefile:1508: _module_/tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo] Error 2
make[3]: *** [Makefile:146: sub-make] Error 2
make[2]: *** [Makefile:24: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/ganihdijy50pgqxpqmlwlk9alikv9nf0-linux-4.15-dev/lib/modules/4.15.0/build'
make[1]: *** [/tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo/Makefile.include.footer:101: vboxvideo] Error 2
make[1]: Leaving directory '/tmp/nix-build-VirtualBox-GuestAdditions-5.2.6-4.15.drv-0/install/src/vboxguest-5.2.6/vboxvideo'
make: *** [Makefile:34: all] Error 1
builder for ‘/nix/store/wl28l39s94lfbjqw851kqs5ar5aw1m9h-VirtualBox-GuestAdditions-5.2.6-4.15.drv’ failed with exit code 2
```
