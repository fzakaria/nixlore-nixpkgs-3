From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxxabi: use cmake as native build input
Date: Tue, 12 Jun 2018 21:09:04 +0000
Message-ID: <41900.c396734698@nixpkgs.nixlore.dev>
In-Reply-To: <41900@nixpkgs.nixlore.dev>
References: <41900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41900#issuecomment-396734698
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually this might be introducing its own issue:

```
builder for '/nix/store/rhvp99aryldqa1adi14hm09iz9wqpg60-libc++abi-3.9.1-aarch64-apple-ios.drv' failed with exit code 127; last 10 log lines:
  source root is libcxxabi-3.9.1.src
  unpacking source archive /nix/store/0ry8hihgwjdnifnfpkyk8vfdcndvig8m-libcxx-3.9.1.src.tar.xz
  unpacking source archive /nix/store/wbprv4amvhnp8alw8fhx7hpgmnwxa3br-llvm-3.9.1.src.tar.xz
  setting SOURCE_DATE_EPOCH to timestamp 1471277406 of file libcxxabi-3.9.1.src/test/test_demangle.pass.cpp
  patching sources
  updateAutotoolsGnuConfigScriptsPhase
  configuring
  fixing cmake files...
  cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/1r4881l4sga4hjzlhsbwv8s9ay4jaapn-libc++abi-3.9.1-aarch64-apple-ios/include -DCMAKE_INSTALL_LIBDIR=/nix/store/1r4881l4sga4hjzlhsbwv8s9ay4jaapn-libc++abi-3.9.1-aarch64-apple-ios/lib -DCMAKE_INSTALL_NAME_DIR=/nix/store/1r4881l4sga4hjzlhsbwv8s9ay4jaapn-libc++abi-3.9.1-aarch64-apple-ios/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_DEPLOYMENT_TARGET= -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/a1w8w04kr8b1glznwqyf4najcqz61pqa-aarch64-apple-ios-cctools-binutils-darwin/bin/aarch64-apple-ios-strip -DCMAKE_RANLIB=/nix/store/a1w8w04kr8b1glznwqyf4najcqz61pqa-aarch64-apple-ios-cctools-binutils-darwin/bin/aarch64-apple-ios-ranlib -DCMAKE_AR=/nix/store/a1w8w04kr8b1glznwqyf4najcqz61pqa-aarch64-apple-ios-cctools-binutils-darwin/bin/aarch64-apple-ios-ar -DCMAKE_C_COMPILER=aarch64-apple-ios-clang -DCMAKE_CXX_COMPILER=aarch64-apple-ios-clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/1r4881l4sga4hjzlhsbwv8s9ay4jaapn-libc++abi-3.9.1-aarch64-apple-ios -DLLVM_PATH=/private/tmp/nix-build-libc++abi-3.9.1-aarch64-apple-ios.drv-0/llvm-3.9.1.src -DLIBCXXABI_LIBCXX_INCLUDES=/private/tmp/nix-build-libc++abi-3.9.1-aarch64-apple-ios.drv-0/libcxx-3.9.1.src/include 
  /nix/store/z745hk4k2dzbv6dp2ydfpx7s4r6560cj-cmake-3.11.2/nix-support/setup-hook: line 79: cmake: command not found
```

I can't figure out why cmake can't be found. Is the buildPackages affecting it?
