From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Mon, 16 Oct 2017 09:08:25 +0000
Message-ID: <30434.c336826452@nixpkgs.nixlore.dev>
In-Reply-To: <30434@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#issuecomment-336826452
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I meant not using "-j n" option.

After activating sandboxing (using /etc/nix/nix.conf, because I am not on NixOS but Fedora), I am getting the same error, but apparently at a different point:

```
____[1,567 / 4,608] Writing file tensorflow/core/libfunctional_ops_op_lib.pic.lo-2.params
____[1,591 / 4,769] Writing file tensorflow/core/kernels/libsegment_reduction_ops_gpu.pic.lo-2.params
____[1,653 / 4,926] Writing file tensorflow/core/kernels/liblookup_table_op.pic.lo-2.params
____[1,703 / 4,982] Compiling external/boringssl/linux-x86_64/crypto/bn/x86_64-mont5.S
____[1,817 / 4,982] Compiling external/boringssl/src/crypto/bn/add.c
____[1,828 / 4,982] Compiling external/boringssl/src/crypto/refcount_lock.c
____[1,931 / 4,982] Compiling external/boringssl/src/crypto/bn/mul.c
____[1,965 / 4,982] Compiling external/boringssl/src/crypto/hmac/hmac.c
____[2,045 / 4,987] Compiling external/curl/lib/hash.c
____[2,086 / 4,996] Writing file external/highwayhash/libsip_hash.a-2.params [for host]
____[2,098 / 5,010] Compiling external/png_archive/pngmem.c [for host]
____[2,243 / 5,017] Compiling external/grpc/src/core/lib/iomgr/load_file.c
____[2,244 / 5,017] Compiling external/grpc/src/core/lib/iomgr/timer_heap.c
____[2,245 / 5,017] Compiling external/grpc/src/core/lib/iomgr/udp_server.c
____[2,252 / 5,017] Compiling external/grpc/src/core/lib/surface/server.c
____[2,245 / 5,017] Compiling external/grpc/src/core/lib/iomgr/timer.c
ERROR: /tmp/nix-build-python3.6-tensorflow-1.3.1.drv-0/tensorflow-v1.3.1-src/output/external/protobuf/BUILD:269:1: Executing genrule @protobuf//:generate_js_well_known_types_embed failed: bash failed: error executing command /nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/bash -c ... (remaining 1 argument(s) skipped): com.google.devtools.build.lib.shell.BadExitStatusException: Process exited with status 127.
bazel-out/host/bin/external/protobuf/js_embed: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
____Building complete.
Target //tensorflow/tools/pip_package:build_pip_package failed to build
Use --verbose_failures to see the command lines of failed build steps.
____Elapsed time: 77.122s, Critical Path: 55.70s
builder for ‘/nix/store/igx4pla9mmc5p475z65xmwz7x0nzvqy8-python3.6-tensorflow-1.3.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/73ram5ch0sp485gk6pn28wcvgg51x9zy-python3-3.6.2-env.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/73ram5ch0sp485gk6pn28wcvgg51x9zy-python3-3.6.2-env.drv’ failed
/usr/local/bin/nix-shell: failed to build all dependencies
```
