From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lmdb: 0.9.21 -> 0.9.22
Date: Sun, 01 Apr 2018 08:41:44 +0000
Message-ID: <38289.c377772189@nixpkgs.nixlore.dev>
In-Reply-To: <38289@nixpkgs.nixlore.dev>
References: <38289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38289#issuecomment-377772189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38289&attempt_id=e3767f8e-8c1e-4404-93b1-d23d9fe429ee)

Attempted: lmdb

Partial log (click to expand)
```
cc -pthread -O2 -g -W -Wall -Wno-unused-parameter -Wbad-function-cast -Wuninitialized  -Wl,-install_name,/nix/store/df0k7kbha71ikqlcjja8d31hh1j6h603-lmdb-0.9.22/lib/liblmdb.so mtest4.o liblmdb.a  -o mtest4
cc -pthread -O2 -g -W -Wall -Wno-unused-parameter -Wbad-function-cast -Wuninitialized   -c mtest5.c
cc -pthread -O2 -g -W -Wall -Wno-unused-parameter -Wbad-function-cast -Wuninitialized  -Wl,-install_name,/nix/store/df0k7kbha71ikqlcjja8d31hh1j6h603-lmdb-0.9.22/lib/liblmdb.so mtest5.o liblmdb.a  -o mtest5
running tests
ar rs liblmdb.a mdb.o midl.o
gcc -pthread -O2 -g -W -Wall -Wno-unused-parameter -Wbad-function-cast -Wuninitialized   mdb_stat.o liblmdb.a  -o mdb_stat
make: gcc: Command not found
make: *** [Makefile:95: mdb_stat] Error 127
builder for '/nix/store/hzf8adj4812158fcjj1bx5jvmnz36pz4-lmdb-0.9.22.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/hzf8adj4812158fcjj1bx5jvmnz36pz4-lmdb-0.9.22.drv' failed
```
