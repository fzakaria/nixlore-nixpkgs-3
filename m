From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin
Date: Tue, 26 Jun 2018 13:47:16 +0000
Message-ID: <42609.c400314811@nixpkgs.nixlore.dev>
In-Reply-To: <42609@nixpkgs.nixlore.dev>
References: <42609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42609#issuecomment-400314811
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42609&attempt_id=3689ef44-592f-449e-93cc-46f498285ee2)

Attempted: bazel

Partial log (click to expand)
```
./tools/test/collect_coverage.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/xain263p9gxvb4h2a3cy2836k872qcgx-bash/bin/bash -x"
./tools/test/test-setup.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xain263p9gxvb4h2a3cy2836k872qcgx-bash/bin/bash"
configuring
no configure script, doing nothing
building
Building Bazel from scratch....../usr/bin/xcrun clang -fobjc-arc -framework CoreServices -framework Foundation -o /tmp/bazel_FJVCFHwC/archive/_embedded_binaries/xcode-locator tools/osx/xcode_locator.m
xcode-select: error: no developer tools were found at '/Applications/Xcode.app', and no install could be requested (perhaps no UI is present), please install manually from 'developer.apple.com'.
/nix/store/7amnc2662p390bgzj6c0snylj19vxmj2-stdenv-darwin/setup: line 1291: ./output/bazel: No such file or directory
builder for '/nix/store/rwkfqqn0i34bp81qdqk6y6zfymry0pfk-bazel-0.13.0.drv' failed with exit code 127
[31;1merror:[0m build of '/nix/store/rwkfqqn0i34bp81qdqk6y6zfymry0pfk-bazel-0.13.0.drv' failed
```
