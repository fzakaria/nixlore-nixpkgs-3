From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: remove dependence on buildFHSUserEnv
Date: Mon, 27 Feb 2017 23:42:07 +0000
Message-ID: <23074.c282894273@nixpkgs.nixlore.dev>
In-Reply-To: <23074@nixpkgs.nixlore.dev>
References: <23074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23074#issuecomment-282894273
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test phase is failing when in sandboxed mode due to no `/usr/bin/env` being available there.
https://hydra.nixos.org/build/49443813
```
//examples/java-native/src/test/java/com/example/myproject:hello         FAILED in 1 out of 2 in 0.1s
  /tmp/nix-build-bazel-0.4.4.drv-0/_bazel_nixbld/c8355d9ca7205113d128945ce10aaae4/execroot/nix-build-bazel-0.4.4.drv-0/bazel-out/local-fastbuild/testlogs/examples/java-native/src/test/java/com/example/myproject/hello/test.log

Executed 1 out of 1 test: 1 fails locally.
note: keeping build directory ‘/tmp/nix-build-bazel-0.4.4.drv-0’
builder for ‘/nix/store/9i9ibabnsb56wds894hzp0b6a7d3ka86-bazel-0.4.4.drv’ failed with exit code 3
error: build of ‘/nix/store/9i9ibabnsb56wds894hzp0b6a7d3ka86-bazel-0.4.4.drv’ failed

$ cat /tmp/nix-build-bazel-0.4.4.drv-0/_bazel_nixbld/c8355d9ca7205113d128945ce10aaae4/execroot/nix-build-bazel-0.4.4.drv-0/bazel-out/local-fastbuild/testlogs/examples/java-native/src/test/java/com/example/myproject/hello/test.log
exec ${PAGER:-/usr/bin/less} "$0" || exit 1
-----------------------------------------------------------------------------
external/bazel_tools/tools/test/test-setup.sh: /tmp/nix-build-bazel-0.4.4.drv-0/_bazel_nixbld/c8355d9ca7205113d128945ce10aaae4/bazel-sandbox/343e6c44-d0f3-45dd-a9c6-35372cdbe3ef-3/execroot/nix-build-bazel-0.4.4.drv-0/bazel-out/local-fastbuild/bin/examples/java-native/src/test/java/com/example/myproject/hello.runfiles/io_bazel/examples/java-native/src/test/java/com/example/myproject/hello: /usr/bin/env: bad interpreter: No such file or directory
```
