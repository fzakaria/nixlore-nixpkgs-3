From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhash: cleanup, 1.3.3 -> 1.3.5
Date: Mon, 05 Feb 2018 13:20:53 +0000
Message-ID: <34214.c363082435@nixpkgs.nixlore.dev>
In-Reply-To: <34214@nixpkgs.nixlore.dev>
References: <34214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34214#issuecomment-363082435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34214&attempt_id=41c44bea-dc82-48cc-9c76-e7c691d8b513)

Partial log (click to expand)
```
sed -n '1s/.*/{ global:/p; s/^RHASH_API.* \([a-z0-9_]\+\)(.*/  \1;/p; $s/.*/local: *; };/p' rhash.h rhash_torrent.h rhash_timing.h > exports.sym
clang -fpic  -pipe -DIN_RHASH  -O2 -DNDEBUG -fomit-frame-pointer -ffunction-sections -fdata-sections -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-prototypes -Wmissing-declarations -shared algorithms.c byte_order.c plug_openssl.c rhash.c rhash_timing.c rhash_torrent.c aich.c crc32.c ed2k.c edonr.c hex.c md4.c md5.c sha1.c sha256.c sha512.c sha3.c ripemd-160.c gost.c has160.c snefru.c tiger.c tiger_sbox.c tth.c torrent.c whirlpool.c whirlpool_sbox.c -Wl,--version-script,exports.sym,-soname,librhash.so.0   -o librhash.so.0
ld: unknown option: --version-script
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:191: librhash.so.0] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-rhash-1.3.5.drv-0/RHash-1.3.5/librhash'
make: *** [Makefile:143: librhash/librhash.0.dylib] Error 2
builder for '/nix/store/hxgzf1yac6dksm54f65r6n050wshiss8-rhash-1.3.5.drv' failed with exit code 2
cannot build derivation '/nix/store/b95nl3md1zkpy5nki5pl4x2mdml2qlsb-cmake-3.10.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/b95nl3md1zkpy5nki5pl4x2mdml2qlsb-cmake-3.10.2.drv', '/nix/store/hxgzf1yac6dksm54f65r6n050wshiss8-rhash-1.3.5.drv' failed
```
