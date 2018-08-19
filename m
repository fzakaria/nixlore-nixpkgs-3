From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libical: 3.0.3 -> 3.0.4
Date: Sun, 19 Aug 2018 21:27:40 +0000
Message-ID: <45196.c414157192@nixpkgs.nixlore.dev>
In-Reply-To: <45196@nixpkgs.nixlore.dev>
References: <45196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45196#issuecomment-414157192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45196&attempt_id=e470d6b9-33c5-4be6-8624-52f5b7549411)

Attempted: libical

Partial log (click to expand)
```
FAILED: src/libical/libical-3.0.4.gir
cd /tmp/nix-build-libical-3.0.4.drv-0/source/build/src/libical && /nix/store/g04zj7mcrzkd192806s56fpnpvkbf7xh-cmake-3.11.2/bin/cmake -E env "CC='/nix/store/7qw2hb02ychpaabvxs2yq16p1cc0i1jc-clang-wrapper-5.0.2/bin/clang'" /nix/store/9iqs1yabf6cwc67whw80w34s8ak3p863-gobject-introspection-1.56.0-dev/bin/g-ir-scanner -I/tmp/nix-build-libical-3.0.4.drv-0/source/src/libical /tmp/nix-build-libical-3.0.4.drv-0/source/build/src/libical/ical.h --namespace=libical --nsversion=3.0.4 --no-libtool --library=ical --include=GObject-2.0 -L/tmp/nix-build-libical-3.0.4.drv-0/source/build/lib --output /tmp/nix-build-libical-3.0.4.drv-0/source/build/src/libical/libical-3.0.4.gir --accept-unprefixed
g-ir-scanner: link: /nix/store/7qw2hb02ychpaabvxs2yq16p1cc0i1jc-clang-wrapper-5.0.2/bin/clang -o /private/tmp/nix-build-libical-3.0.4.drv-0/source/build/src/libical/tmp-introspectyEbZsh/libical-3.0.4 /private/tmp/nix-build-libical-3.0.4.drv-0/source/build/src/libical/tmp-introspectyEbZsh/libical-3.0.4.o -L. -Wl,-rpath,. -lical -L/tmp/nix-build-libical-3.0.4.drv-0/source/build/lib -Wl,-rpath,/tmp/nix-build-libical-3.0.4.drv-0/source/build/lib -L/nix/store/69zsc7sg4908xqxww13q33lp9bwak3i7-glib-2.56.0/lib -lgio-2.0 -lgobject-2.0 -lgmodule-2.0 -lglib-2.0
dyld: Library not loaded: libical.3.dylib
  Referenced from: /private/tmp/nix-build-libical-3.0.4.drv-0/source/build/src/libical/tmp-introspectyEbZsh/libical-3.0.4
  Reason: image not found
Command '[u'/private/tmp/nix-build-libical-3.0.4.drv-0/source/build/src/libical/tmp-introspectyEbZsh/libical-3.0.4', u'--introspect-dump=/private/tmp/nix-build-libical-3.0.4.drv-0/source/build/src/libical/tmp-introspectyEbZsh/functions.txt,/private/tmp/nix-build-libical-3.0.4.drv-0/source/build/src/libical/tmp-introspectyEbZsh/dump.xml']' returned non-zero exit status -6
ninja: build stopped: subcommand failed.
builder for '/nix/store/dn25lbjwx3gfvg8827q9v2srjc4x9drm-libical-3.0.4.drv' failed with exit code 1
error: build of '/nix/store/dn25lbjwx3gfvg8827q9v2srjc4x9drm-libical-3.0.4.drv' failed
```
