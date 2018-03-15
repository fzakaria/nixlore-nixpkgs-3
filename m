From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 5.10.3 -> 5.11.3
Date: Thu, 15 Mar 2018 11:56:06 +0000
Message-ID: <37093.c373351698@nixpkgs.nixlore.dev>
In-Reply-To: <37093@nixpkgs.nixlore.dev>
References: <37093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37093#issuecomment-373351698
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37093&attempt_id=04f0aa75-f2be-48f5-a947-a6135012f208)

Attempted: rocksdb

Partial log (click to expand)
```
                 from db/db_iter.cc:10:
./util/coding.h: In function 'uint64_t rocksdb::DecodeFixed64(const char*)':
./util/coding.h:114:1: warning: control reaches end of non-void function [-Wreturn-type]
 }
 ^
make: *** [Makefile:1836: db/db_impl_files.o] Error 1
make: *** [Makefile:1836: db/db_iter.o] Error 1
make: *** [Makefile:1836: db/column_family.o] Error 1
builder for '/nix/store/7hsmcpbp37qwn20hk4w0bd4f0vvvf3mm-rocksdb-5.11.3.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/7hsmcpbp37qwn20hk4w0bd4f0vvvf3mm-rocksdb-5.11.3.drv' failed
```
