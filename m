From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIMP 2.10
Date: Sun, 29 Apr 2018 13:32:13 +0000
Message-ID: <37915.c385251759@nixpkgs.nixlore.dev>
In-Reply-To: <37915@nixpkgs.nixlore.dev>
References: <37915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37915#issuecomment-385251759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37915&attempt_id=c6922dfc-804d-462a-ae89-2a3fe2824916)

Attempted: gdk_pixbuf, gegl_0_4, gimp, gimpPlugins.lqrPlugin, gmic, mypaint-brushes, ufraw

The following builds were skipped because they don't evaluate on aarch64-linux: gimpPlugins.focusblur, gimpPlugins.texturize

Partial log (click to expand)
```
make[2]: *** [Makefile:1225: check-recursive] Error 1
make[2]: Leaving directory '/build/gimp-2.10.0/app'
make[1]: *** [Makefile:841: check-recursive] Error 1
make[1]: Leaving directory '/build/gimp-2.10.0'
make: *** [Makefile:1134: check] Error 2
builder for '/nix/store/9pf0ld7sh87ki5z05dhk4ic99g0hywxn-gimp-2.10.0.drv' failed with exit code 2
cannot build derivation '/nix/store/6wmbdzsf9zdnakk3n14qpnjp9i3xx0my-gmic-2.2.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cmv70q07wl6ah6z4lv72ic6i3rf1id0m-lqr-plugin-0.6.1-gimp-2.10.0-plugin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b36chfsvvz0x96p8pf2ivq9wa04qsgym-ufraw-0.22.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6wmbdzsf9zdnakk3n14qpnjp9i3xx0my-gmic-2.2.2.drv', '/nix/store/9pf0ld7sh87ki5z05dhk4ic99g0hywxn-gimp-2.10.0.drv', '/nix/store/b36chfsvvz0x96p8pf2ivq9wa04qsgym-ufraw-0.22.drv', '/nix/store/cmv70q07wl6ah6z4lv72ic6i3rf1id0m-lqr-plugin-0.6.1-gimp-2.10.0-plugin.drv' failed
```
