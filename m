From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: 0.8.7 -> 0.9.1
Date: Sat, 13 Oct 2018 13:57:11 +0000
Message-ID: <46257.c429544090@nixpkgs.nixlore.dev>
In-Reply-To: <46257@nixpkgs.nixlore.dev>
References: <46257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46257#issuecomment-429544090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46257&attempt_id=11e539fd-ded4-46af-bc54-d3011ad9bcec)

Attempted: opendkim

Partial log (click to expand)
```
clang-5.0: error: no such file or directory: 'confCCOPTS_SO'
make: *** [Makefile:313: depend] Error 1
Making in /private/tmp/nix-build-libmilter-8.15.2.drv-0/sendmail-8.15.2/obj.Darwin.16.3.0.x86_64/libmilter
cc -traditional-cpp -pipe  -O3 -I. -I../../sendmail   -I../../include  -DDARWIN -DNETINET6 -DNOT_SENDMAIL -Dsm_snprintf=snprintf   confCCOPTS_SO -DXP_MT   -c -o main.o main.c
clang-5.0: error: no such file or directory: 'confCCOPTS_SO'
clang-5.0: error: the clang compiler does not support '-traditional-cpp'
make: *** [<builtin>: main.o] Error 1
builder for '/nix/store/8jdcimkv2z854mrsli70m01p1129zvsf-libmilter-8.15.2.drv' failed with exit code 2
cannot build derivation '/nix/store/zykhk70dh1437v17b1s7cfshj38llpy6-opendkim-2.10.3.drv': 2 dependencies couldn't be built
error: build of '/nix/store/zykhk70dh1437v17b1s7cfshj38llpy6-opendkim-2.10.3.drv' failed
```
