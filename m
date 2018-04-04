From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb_lite: Fix
Date: Wed, 04 Apr 2018 08:09:58 +0000
Message-ID: <38415.c378517227@nixpkgs.nixlore.dev>
In-Reply-To: <38415@nixpkgs.nixlore.dev>
References: <38415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38415#issuecomment-378517227
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38415&attempt_id=756abad2-75f1-4db5-8c9d-20692baf13d3)

Attempted: rocksdb

Partial log (click to expand)
```
                 from ./db/builder.h:13,
                 from db/repair.cc:68:
./util/coding.h: In function 'uint64_t rocksdb::DecodeFixed64(const char*)':
./util/coding.h:114:1: warning: control reaches end of non-void function [-Wreturn-type]
 }
 ^
make: *** [Makefile:1835: db/repair.o] Error 1
make: *** [Makefile:1835: db/internal_stats.o] Error 1
builder for '/nix/store/b43n768844vp2v1ib60wsyxf5lvfagjp-rocksdb-5.10.3.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/b43n768844vp2v1ib60wsyxf5lvfagjp-rocksdb-5.10.3.drv' failed
```
