From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfst: 1.6.8 -> 1.6.9
Date: Wed, 08 Aug 2018 20:44:12 +0000
Message-ID: <44731.c411545886@nixpkgs.nixlore.dev>
In-Reply-To: <44731@nixpkgs.nixlore.dev>
References: <44731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44731#issuecomment-411545886
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44731&attempt_id=df667399-d298-438e-8bd3-72e432722ea5)

Attempted: openfst

Partial log (click to expand)
```
/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash ../../libtool  --tag=CXX   --mode=link g++  -std=c++11   -o fstcompile fstcompile.o fstcompile-main.o ../script/libfstscript.la ../lib/libfst.la -lm -ldl
libtool: link: g++ -std=c++11 -o .libs/fstcompile fstcompile.o fstcompile-main.o  ../script/.libs/libfstscript.so ../lib/.libs/libfst.so -lm -ldl -Wl,-rpath -Wl,/nix/store/wvgbba3fsgs3hqvcqpr438zpwf5w6nkg-openfst-1.6.9/lib
g++ -DHAVE_CONFIG_H   -I./../include -I./../script  -fno-exceptions -funsigned-char  -std=c++11 -c -o fstcompose.o fstcompose.cc
g++ -DHAVE_CONFIG_H   -I./../include -I./../script  -fno-exceptions -funsigned-char  -std=c++11 -c -o fstcompose-main.o fstcompose-main.cc
/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash ../../libtool  --tag=CXX   --mode=link g++  -std=c++11   -o fstcompose fstcompose.o fstcompose-main.o ../script/libfstscript.la ../lib/libfst.la -lm -ldl
libtool: link: g++ -std=c++11 -o .libs/fstcompose fstcompose.o fstcompose-main.o  ../script/.libs/libfstscript.so ../lib/.libs/libfst.so -lm -ldl -Wl,-rpath -Wl,/nix/store/wvgbba3fsgs3hqvcqpr438zpwf5w6nkg-openfst-1.6.9/lib
g++ -DHAVE_CONFIG_H   -I./../include -I./../script  -fno-exceptions -funsigned-char  -std=c++11 -c -o fstconcat.o fstconcat.cc
g++ -DHAVE_CONFIG_H   -I./../include -I./../script  -fno-exceptions -funsigned-char  -std=c++11 -c -o fstconcat-main.o fstconcat-main.cc
building of '/nix/store/a6lzi04l4wp1cxjmiqqqpqfh06kqhn1f-openfst-1.6.9.drv' timed out after 3600 seconds
error: build of '/nix/store/a6lzi04l4wp1cxjmiqqqpqfh06kqhn1f-openfst-1.6.9.drv' failed
```
