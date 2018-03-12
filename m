From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: Prepare for #34444
Date: Mon, 12 Mar 2018 23:10:26 +0000
Message-ID: <36885.c372492715@nixpkgs.nixlore.dev>
In-Reply-To: <36885@nixpkgs.nixlore.dev>
References: <36885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36885#issuecomment-372492715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36885&attempt_id=baac45dd-4d74-4dc9-beee-bd5128b2d196)

Attempted: ceph, dvdisaster, nethack, pond

The following builds were skipped because they don't evaluate on aarch64-linux: pharo, robo3t

Partial log (click to expand)
```
 ^
./util/coding.h: In function 'uint64_t rocksdb::DecodeFixed64(const char*)':
./util/coding.h:114:1: warning: control reaches end of non-void function [-Wreturn-type]
 }
 ^
make: *** [Makefile:1835: db/write_batch.o] Error 1
make: *** [Makefile:1835: db/db_impl_open.o] Error 1
builder for '/nix/store/qqphgaxm3gc4lks6bkgjkf6p8gdlzmkw-rocksdb-5.10.3.drv' failed with exit code 2
cannot build derivation '/nix/store/jxwh06fj57fk9g1xy32b2882q5i1mwib-ceph-12.2.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/jxwh06fj57fk9g1xy32b2882q5i1mwib-ceph-12.2.2.drv', '/nix/store/sxlr85fvkvir3jkx6j1ycnrh8d75ga2a-pond-20150830-bce6e0d.drv' failed
```
