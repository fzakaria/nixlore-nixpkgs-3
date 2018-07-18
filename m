From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: Set a sensible strict action environment.
Date: Wed, 18 Jul 2018 16:57:57 +0000
Message-ID: <43530.c406002352@nixpkgs.nixlore.dev>
In-Reply-To: <43530@nixpkgs.nixlore.dev>
References: <43530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43530#issuecomment-406002352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43530&attempt_id=24395b45-c042-46d5-9308-0313b4a85540)

Attempted: bazel

Partial log (click to expand)
```
./tools/test/collect_coverage.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/4b394rnkm139ykzzhgl453g7pwj2wh8v-bash/bin/bash -x"
./tools/test/test-setup.sh: interpreter directive changed from "/bin/bash" to "/nix/store/4b394rnkm139ykzzhgl453g7pwj2wh8v-bash/bin/bash"
configuring
no configure script, doing nothing
building
Building Bazel from scratch....../usr/bin/xcrun clang -fobjc-arc -framework CoreServices -framework Foundation -o /tmp/.bazel-30001/bazel_WbI8Um1G/archive/_embedded_binaries/xcode-locator tools/osx/xcode_locator.m
xcode-select: error: no developer tools were found at '/Applications/Xcode.app', and no install could be requested (perhaps no UI is present), please install manually from 'developer.apple.com'.
/nix/store/znciimv8frnpfdhqpwc2nmxfgrjvxs1b-stdenv-darwin/setup: line 1291: ./output/bazel: No such file or directory
builder for '/nix/store/pdx5dpdqg9j9vzmbv79zs353jjvgb1bl-bazel-0.15.1.drv' failed with exit code 127
[31;1merror:[0m build of '/nix/store/pdx5dpdqg9j9vzmbv79zs353jjvgb1bl-bazel-0.15.1.drv' failed
```
