From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 5.1.2 to 5.10.2
Date: Tue, 06 Feb 2018 19:10:21 +0000
Message-ID: <34662.c363531556@nixpkgs.nixlore.dev>
In-Reply-To: <34662@nixpkgs.nixlore.dev>
References: <34662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34662#issuecomment-363531556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34662&attempt_id=5283244e-fded-4fb0-b2e1-a94eb0b8446b)

Partial log (click to expand)
```
In file included from db/db_impl.cc:93:0:
./util/sst_file_manager_impl.h:95:3: error: 'port' does not name a type
   port::Mutex mu_;
   ^~~~
make: *** [Makefile:1835: db/compaction_job.o] Error 1
make: *** [Makefile:1835: db/forward_iterator.o] Error 1
make: *** [Makefile:1835: db/compacted_db_impl.o] Error 1
make: *** [Makefile:1835: db/db_impl.o] Error 1
builder for '/nix/store/fsq399ws80dqca18h27xq3rwxraa0a45-rocksdb-5.10.2.drv' failed with exit code 2
error: build of '/nix/store/fsq399ws80dqca18h27xq3rwxraa0a45-rocksdb-5.10.2.drv' failed
```
