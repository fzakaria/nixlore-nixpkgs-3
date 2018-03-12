From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: Fix #30902
Date: Mon, 12 Mar 2018 23:00:37 +0000
Message-ID: <34444.c372490814@nixpkgs.nixlore.dev>
In-Reply-To: <34444@nixpkgs.nixlore.dev>
References: <34444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34444#issuecomment-372490814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34444&attempt_id=8d2e99a7-d2d2-449c-8664-af9a20625866)

Attempted: ceph, dvdisaster, nethack, stdenv

The following builds were skipped because they don't evaluate on aarch64-linux: robo3t

Partial log (click to expand)
```
 }
 ^
make: *** [Makefile:1835: db/db_iter.o] Error 1
make: *** [Makefile:1835: db/managed_iterator.o] Error 1
make: *** [Makefile:1835: db/compaction_job.o] Error 1
make: *** [Makefile:1835: db/db_impl_files.o] Error 1
make: *** [Makefile:1835: db/version_set.o] Error 1
builder for '/nix/store/qqphgaxm3gc4lks6bkgjkf6p8gdlzmkw-rocksdb-5.10.3.drv' failed with exit code 2
cannot build derivation '/nix/store/jxwh06fj57fk9g1xy32b2882q5i1mwib-ceph-12.2.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/jxwh06fj57fk9g1xy32b2882q5i1mwib-ceph-12.2.2.drv' failed
```
