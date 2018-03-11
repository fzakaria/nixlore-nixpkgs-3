From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: use split outputs
Date: Sun, 11 Mar 2018 15:57:12 +0000
Message-ID: <36809.c372125901@nixpkgs.nixlore.dev>
In-Reply-To: <36809@nixpkgs.nixlore.dev>
References: <36809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36809#issuecomment-372125901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36809&attempt_id=58f093b7-1439-4e53-b967-96946c72b41e)

Attempted: rocksdb

Partial log (click to expand)
```
 ^
./util/coding.h: In function 'uint64_t rocksdb::DecodeFixed64(const char*)':
./util/coding.h:114:1: warning: control reaches end of non-void function [-Wreturn-type]
 }
 ^
make: *** [Makefile:1835: db/write_batch.o] Error 1
make: *** [Makefile:1835: db/column_family.o] Error 1
make: *** [Makefile:1835: db/db_impl.o] Error 1
builder for '/nix/store/qqphgaxm3gc4lks6bkgjkf6p8gdlzmkw-rocksdb-5.10.3.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/qqphgaxm3gc4lks6bkgjkf6p8gdlzmkw-rocksdb-5.10.3.drv' failed
```
