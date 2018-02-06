From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 5.1.2 to 5.10.2
Date: Tue, 06 Feb 2018 14:29:29 +0000
Message-ID: <34662.c363438645@nixpkgs.nixlore.dev>
In-Reply-To: <34662@nixpkgs.nixlore.dev>
References: <34662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34662#issuecomment-363438645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34662&attempt_id=67a81f28-5e0b-4125-8425-b61e9d71aac2)

Partial log (click to expand)
```
 ^
./util/coding.h: In function 'uint64_t rocksdb::DecodeFixed64(const char*)':
./util/coding.h:114:1: error: control reaches end of non-void function [-Werror=return-type]
 }
 ^
cc1plus: all warnings being treated as errors
make: *** [Makefile:1835: table/block_based_table_reader.o] Error 1
make: *** [Makefile:1835: db/db_impl.o] Error 1
builder for '/nix/store/07mk6cb6vmb4dki5cp252jzm1c0160zx-rocksdb-5.10.2.drv' failed with exit code 2
error: build of '/nix/store/07mk6cb6vmb4dki5cp252jzm1c0160zx-rocksdb-5.10.2.drv' failed
```
