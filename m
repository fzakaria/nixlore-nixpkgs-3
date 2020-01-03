From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsStatic.protobuf fails to build
Date: Fri, 03 Jan 2020 10:56:15 +0000
Message-ID: <76873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76873
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
libtool: link: x86_64-unknown-linux-musl-ranlib .libs/libprotoc.a
libtool: link: ( cd ".libs" && rm -f "libprotoc.la" && ln -s "../libprotoc.la" "libprotoc.la" )
/nix/store/86ap9r7vjvcy44kskgms1yc1wxdsiq2z-bash-4.4-p23/bin/bash ../libtool  --tag=CXX   --mode=link x86_64-unknown-linux-musl-g++ -pthread -DHAVE_PTHREAD=1 -DHAVE_ZLIB=1 -Wall -Wno-sign-compare -O2 -g -std=c++>
libtool: link: x86_64-unknown-linux-musl-g++ -pthread -DHAVE_PTHREAD=1 -DHAVE_ZLIB=1 -Wall -Wno-sign-compare -O2 -g -std=c++11 -DNDEBUG -pthread -o protoc google/protobuf/compiler/main.o  ./.libs/libprotobuf.a .>
/nix/store/394p75bacqaiv0xvyna0kazf2lg16sjs-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: attempted static link of dynamic object `/nix/store/yqhy357p4spkggdnklsai99gby5z4515-x86_64>
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:3924: protoc] Error 1
make[2]: Leaving directory '/build/source/src'
make[1]: *** [Makefile:1597: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:1504: all] Error 2
```

Nixpkgs at 016111e839ec15e23c080da8ff955a548155202c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76873
