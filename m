From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sat, 28 Dec 2019 21:57:49 +0000
Message-ID: <75798.r336929133@nixpkgs.nixlore.dev>
In-Reply-To: <75798@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#pullrequestreview-336929133
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsStatic.woff2` fails to build:
```
[ 65%] Linking CXX executable woff2_decompress
/nix/store/ypkv17q3b76nc984wp07ibzwm98h24xr-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/xsdgh4fwbailb3iyhl652cc8sd79q7lr-brotli-1.0.7-x86_64-unknown-linux-musl-lib/lib/libbrotlidec.a(decode.c.o): in function `ProcessCommands':
(.text+0x22d9): undefined reference to `BrotliTransformDictionaryWord'
/nix/store/ypkv17q3b76nc984wp07ibzwm98h24xr-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/xsdgh4fwbailb3iyhl652cc8sd79q7lr-brotli-1.0.7-x86_64-unknown-linux-musl-lib/lib/libbrotlidec.a(decode.c.o): in function `SafeProcessCommands':
(.text+0x3a1a): undefined reference to `BrotliTransformDictionaryWord'
/nix/store/ypkv17q3b76nc984wp07ibzwm98h24xr-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/xsdgh4fwbailb3iyhl652cc8sd79q7lr-brotli-1.0.7-x86_64-unknown-linux-musl-lib/lib/libbrotlidec.a(state.c.o): in function `BrotliDecoderStateInit':
(.text+0x1b0): undefined reference to `BrotliGetDictionary'
/nix/store/ypkv17q3b76nc984wp07ibzwm98h24xr-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: (.text+0x1bc): undefined reference to `BrotliGetTransforms'
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/woff2_decompress.dir/build.make:87: woff2_decompress] Error 1
make[1]: *** [CMakeFiles/Makefile2:228: CMakeFiles/woff2_decompress.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/m8chsjipsxs0samnbsddnpn2gar4r3kr-woff2-1.0.2-x86_64-unknown-linux-musl.drv' failed with exit code 2
```
