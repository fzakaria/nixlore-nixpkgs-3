From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_libical:_2.0.0_=E2=86=92_3.0.3?=
Date: Fri, 29 Jun 2018 14:25:14 +0000
Message-ID: <42762.c401370263@nixpkgs.nixlore.dev>
In-Reply-To: <42762@nixpkgs.nixlore.dev>
References: <42762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42762#issuecomment-401370263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42762&attempt_id=54c33b5c-4847-45a3-91ce-ed639f9cc8cc)

Attempted: libical

The following builds were skipped because they don't evaluate on x86_64-darwin: gnome3.california

Partial log (click to expand)
```
FAILED: src/libical/libical-3.0.3.gir
cd /tmp/nix-build-libical-3.0.3.drv-0/source/build/src/libical && /nix/store/vx755rpgvn8y6bb0kd865872kif0mxml-cmake-3.11.2/bin/cmake -E env "CC='/nix/store/ckq71kkymh1ji2b44xn80wmr7fmi6wr5-clang-wrapper-5.0.2/bin/clang'" /nix/store/rjqyr9ckqkxmrwl2bhvz0ww1c28bpaww-gobject-introspection-1.56.0-dev/bin/g-ir-scanner -I/tmp/nix-build-libical-3.0.3.drv-0/source/src/libical /tmp/nix-build-libical-3.0.3.drv-0/source/build/src/libical/ical.h --namespace=libical --nsversion=3.0.3 --no-libtool --library=ical --include=GObject-2.0 -L/tmp/nix-build-libical-3.0.3.drv-0/source/build/lib --output /tmp/nix-build-libical-3.0.3.drv-0/source/build/src/libical/libical-3.0.3.gir --accept-unprefixed
g-ir-scanner: link: /nix/store/ckq71kkymh1ji2b44xn80wmr7fmi6wr5-clang-wrapper-5.0.2/bin/clang -o /private/tmp/nix-build-libical-3.0.3.drv-0/source/build/src/libical/tmp-introspectJNpX_3/libical-3.0.3 /private/tmp/nix-build-libical-3.0.3.drv-0/source/build/src/libical/tmp-introspectJNpX_3/libical-3.0.3.o -L. -Wl,-rpath,. -lical -L/tmp/nix-build-libical-3.0.3.drv-0/source/build/lib -Wl,-rpath,/tmp/nix-build-libical-3.0.3.drv-0/source/build/lib -L/nix/store/wadfr3k5j0rpfw2kjrwci3hfac528dx2-glib-2.56.0/lib -lgio-2.0 -lgobject-2.0 -lgmodule-2.0 -lglib-2.0
dyld: Library not loaded: libical.3.dylib
  Referenced from: /private/tmp/nix-build-libical-3.0.3.drv-0/source/build/src/libical/tmp-introspectJNpX_3/libical-3.0.3
  Reason: image not found
Command '[u'/private/tmp/nix-build-libical-3.0.3.drv-0/source/build/src/libical/tmp-introspectJNpX_3/libical-3.0.3', u'--introspect-dump=/private/tmp/nix-build-libical-3.0.3.drv-0/source/build/src/libical/tmp-introspectJNpX_3/functions.txt,/private/tmp/nix-build-libical-3.0.3.drv-0/source/build/src/libical/tmp-introspectJNpX_3/dump.xml']' returned non-zero exit status -6
ninja: build stopped: subcommand failed.
builder for '/nix/store/qis9hn7n2n6zzmvllinqy33p48m4hzqr-libical-3.0.3.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/qis9hn7n2n6zzmvllinqy33p48m4hzqr-libical-3.0.3.drv' failed
```
