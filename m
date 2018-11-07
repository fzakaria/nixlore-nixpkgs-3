From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sqlite: 3.24.0 -> 3.25.3
Date: Wed, 07 Nov 2018 08:19:15 +0000
Message-ID: <46852.c436541212@nixpkgs.nixlore.dev>
In-Reply-To: <46852@nixpkgs.nixlore.dev>
References: <46852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46852#issuecomment-436541212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46852&attempt_id=767eb872-c1e0-421d-9980-ae4adad9bed5)

Attempted: sqlite-analyzer

Partial log (click to expand)
```
cp /private/tmp/nix-build-sqlite-analyzer-3.25.3.drv-0/sqlite-src-3250300/ext/session/sqlite3session.h .
tclsh8.6 /private/tmp/nix-build-sqlite-analyzer-3.25.3.drv-0/sqlite-src-3250300/tool/mkccode.tcl /private/tmp/nix-build-sqlite-analyzer-3.25.3.drv-0/sqlite-src-3250300/tool/sqlite3_analyzer.c.in >sqlite3_analyzer.c
./libtool --mode=link clang -g -O2 -DSQLITE_OS_UNIX=1 -I. -I/private/tmp/nix-build-sqlite-analyzer-3.25.3.drv-0/sqlite-src-3250300/src -I/private/tmp/nix-build-sqlite-analyzer-3.25.3.drv-0/sqlite-src-3250300/ext/rtree -I/private/tmp/nix-build-sqlite-analyzer-3.25.3.drv-0/sqlite-src-3250300/ext/icu -I/private/tmp/nix-build-sqlite-analyzer-3.25.3.drv-0/sqlite-src-3250300/ext/fts3 -I/private/tmp/nix-build-sqlite-analyzer-3.25.3.drv-0/sqlite-src-3250300/ext/async -I/private/tmp/nix-build-sqlite-analyzer-3.25.3.drv-0/sqlite-src-3250300/ext/session -D_HAVE_SQLITE_CONFIG_H -DBUILD_sqlite -DNDEBUG -I/nix/store/lbipj0bvhrml9w8jlgs3fmqr8a7zjbl2-tcl-8.6.6/include -DSQLITE_THREADSAFE=1       sqlite3_analyzer.c -o sqlite3_analyzer -L/nix/store/lbipj0bvhrml9w8jlgs3fmqr8a7zjbl2-tcl-8.6.6/lib -ltcl8.6
libtool: link: clang -g -O2 -DSQLITE_OS_UNIX=1 -I. -I/private/tmp/nix-build-sqlite-analyzer-3.25.3.drv-0/sqlite-src-3250300/src -I/private/tmp/nix-build-sqlite-analyzer-3.25.3.drv-0/sqlite-src-3250300/ext/rtree -I/private/tmp/nix-build-sqlite-analyzer-3.25.3.drv-0/sqlite-src-3250300/ext/icu -I/private/tmp/nix-build-sqlite-analyzer-3.25.3.drv-0/sqlite-src-3250300/ext/fts3 -I/private/tmp/nix-build-sqlite-analyzer-3.25.3.drv-0/sqlite-src-3250300/ext/async -I/private/tmp/nix-build-sqlite-analyzer-3.25.3.drv-0/sqlite-src-3250300/ext/session -D_HAVE_SQLITE_CONFIG_H -DBUILD_sqlite -DNDEBUG -I/nix/store/lbipj0bvhrml9w8jlgs3fmqr8a7zjbl2-tcl-8.6.6/include -DSQLITE_THREADSAFE=1 sqlite3_analyzer.c -o sqlite3_analyzer  -L/nix/store/lbipj0bvhrml9w8jlgs3fmqr8a7zjbl2-tcl-8.6.6/lib -ltcl8.6
installing
post-installation fixup
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w7dkgjxwfa4wdinps89569m408mvjk47-sqlite-analyzer-3.25.3/bin
patching script interpreter paths in /nix/store/w7dkgjxwfa4wdinps89569m408mvjk47-sqlite-analyzer-3.25.3
/nix/store/w7dkgjxwfa4wdinps89569m408mvjk47-sqlite-analyzer-3.25.3
```
