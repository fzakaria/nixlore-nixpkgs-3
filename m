From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libical: 3.0.3 -> 3.0.4
Date: Fri, 17 Aug 2018 06:28:36 +0000
Message-ID: <45196.c413770743@nixpkgs.nixlore.dev>
In-Reply-To: <45196@nixpkgs.nixlore.dev>
References: <45196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45196#issuecomment-413770743
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45196&attempt_id=c1d7b3d7-686c-4e96-b38a-a0ee0a6d468c)

Attempted: libical

Partial log (click to expand)
```
FAILED: src/libical/libical-3.0.4.gir
cd /tmp/nix-build-libical-3.0.4.drv-0/source/build/src/libical && /nix/store/fb4r9d26c62dqsm6vi4xxyhpkah10naq-cmake-3.11.2/bin/cmake -E env "CC='/nix/store/f6f3dhwjbi0mwcmd45g89094alxp40li-clang-wrapper-5.0.2/bin/clang'" /nix/store/dprmq5fwk5p15yan41nmagpjyybcg65q-gobject-introspection-1.56.0-dev/bin/g-ir-scanner -I/tmp/nix-build-libical-3.0.4.drv-0/source/src/libical /tmp/nix-build-libical-3.0.4.drv-0/source/build/src/libical/ical.h --namespace=libical --nsversion=3.0.4 --no-libtool --library=ical --include=GObject-2.0 -L/tmp/nix-build-libical-3.0.4.drv-0/source/build/lib --output /tmp/nix-build-libical-3.0.4.drv-0/source/build/src/libical/libical-3.0.4.gir --accept-unprefixed
g-ir-scanner: link: /nix/store/f6f3dhwjbi0mwcmd45g89094alxp40li-clang-wrapper-5.0.2/bin/clang -o /private/tmp/nix-build-libical-3.0.4.drv-0/source/build/src/libical/tmp-introspectj2GX36/libical-3.0.4 /private/tmp/nix-build-libical-3.0.4.drv-0/source/build/src/libical/tmp-introspectj2GX36/libical-3.0.4.o -L. -Wl,-rpath,. -lical -L/tmp/nix-build-libical-3.0.4.drv-0/source/build/lib -Wl,-rpath,/tmp/nix-build-libical-3.0.4.drv-0/source/build/lib -L/nix/store/i02v4z9m5nfwvq1kqvk5qlbhmyhrfwy2-glib-2.56.0/lib -lgio-2.0 -lgobject-2.0 -lgmodule-2.0 -lglib-2.0
dyld: Library not loaded: libical.3.dylib
  Referenced from: /private/tmp/nix-build-libical-3.0.4.drv-0/source/build/src/libical/tmp-introspectj2GX36/libical-3.0.4
  Reason: image not found
Command '[u'/private/tmp/nix-build-libical-3.0.4.drv-0/source/build/src/libical/tmp-introspectj2GX36/libical-3.0.4', u'--introspect-dump=/private/tmp/nix-build-libical-3.0.4.drv-0/source/build/src/libical/tmp-introspectj2GX36/functions.txt,/private/tmp/nix-build-libical-3.0.4.drv-0/source/build/src/libical/tmp-introspectj2GX36/dump.xml']' returned non-zero exit status -6
ninja: build stopped: subcommand failed.
builder for '/nix/store/3126m7381v16ql4nf9lxg2i9406gg992-libical-3.0.4.drv' failed with exit code 1
error: build of '/nix/store/3126m7381v16ql4nf9lxg2i9406gg992-libical-3.0.4.drv' failed
```
