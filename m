From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: Set a sensible strict action environment.
Date: Mon, 16 Jul 2018 11:40:57 +0000
Message-ID: <43530.c405220444@nixpkgs.nixlore.dev>
In-Reply-To: <43530@nixpkgs.nixlore.dev>
References: <43530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43530#issuecomment-405220444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43530&attempt_id=bc5b4a85-ba97-46e4-9f27-32bd7bfde3f5)

Attempted: bazel

Partial log (click to expand)
```
./tools/test/collect_coverage.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/6ylxcy8rr5ssyqfwk7k8hmjywl6c5jvw-bash/bin/bash -x"
./tools/test/test-setup.sh: interpreter directive changed from "/bin/bash" to "/nix/store/6ylxcy8rr5ssyqfwk7k8hmjywl6c5jvw-bash/bin/bash"
configuring
no configure script, doing nothing
building
Building Bazel from scratch....../usr/bin/xcrun clang -fobjc-arc -framework CoreServices -framework Foundation -o /tmp/.bazel-30001/bazel_KBMOqhi6/archive/_embedded_binaries/xcode-locator tools/osx/xcode_locator.m
xcode-select: error: no developer tools were found at '/Applications/Xcode.app', and no install could be requested (perhaps no UI is present), please install manually from 'developer.apple.com'.
/nix/store/7amnc2662p390bgzj6c0snylj19vxmj2-stdenv-darwin/setup: line 1291: ./output/bazel: No such file or directory
builder for '/nix/store/5vyr0l003nfqpkqrnjjb31k0n731qd4z-bazel-0.13.0.drv' failed with exit code 127
[31;1merror:[0m build of '/nix/store/5vyr0l003nfqpkqrnjjb31k0n731qd4z-bazel-0.13.0.drv' failed
```
