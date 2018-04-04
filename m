From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb_lite: Fix
Date: Wed, 04 Apr 2018 01:40:11 +0000
Message-ID: <38415.c378452407@nixpkgs.nixlore.dev>
In-Reply-To: <38415@nixpkgs.nixlore.dev>
References: <38415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38415#issuecomment-378452407
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38415&attempt_id=7887ba60-b3a6-4398-bc54-7e1601b2a4ed)

Attempted: rocksdb_lite

Partial log (click to expand)
```
./util/coding.h: In function 'uint64_t rocksdb::DecodeFixed64(const char*)':
./util/coding.h:114:1: warning: control reaches end of non-void function [-Wreturn-type]
 }
 ^
make: *** [Makefile:1835: table/block_based_table_builder.o] Error 1
make: *** [Makefile:1835: db/db_impl_files.o] Error 1
make: *** [Makefile:1835: db/db_impl_readonly.o] Error 1
make: *** [Makefile:1835: db/db_impl_compaction_flush.o] Error 1
builder for '/nix/store/x7w593dyg5cwq0gdfxcfq11bzjhsac8p-rocksdb-5.10.3.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/x7w593dyg5cwq0gdfxcfq11bzjhsac8p-rocksdb-5.10.3.drv' failed
```
