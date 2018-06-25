From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: Don't hardcode build tools
Date: Mon, 25 Jun 2018 10:36:46 +0000
Message-ID: <42552.c399907861@nixpkgs.nixlore.dev>
In-Reply-To: <42552@nixpkgs.nixlore.dev>
References: <42552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42552#issuecomment-399907861
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42552&attempt_id=a0727fde-0dbf-48ce-b4ec-fd32bed1f93e)

Attempted: bazel

Partial log (click to expand)
```
./tools/test/collect_coverage.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/46y32j94pm0cz6ygywb3wxxj0fdbqj13-bash/bin/bash -x"
./tools/test/test-setup.sh: interpreter directive changed from "/bin/bash" to "/nix/store/46y32j94pm0cz6ygywb3wxxj0fdbqj13-bash/bin/bash"
configuring
no configure script, doing nothing
building
Building Bazel from scratch....../usr/bin/xcrun clang -fobjc-arc -framework CoreServices -framework Foundation -o /tmp/bazel_Fe3Y7WVN/archive/_embedded_binaries/xcode-locator tools/osx/xcode_locator.m
xcode-select: error: no developer tools were found at '/Applications/Xcode.app', and no install could be requested (perhaps no UI is present), please install manually from 'developer.apple.com'.
/nix/store/7amnc2662p390bgzj6c0snylj19vxmj2-stdenv-darwin/setup: line 1291: ./output/bazel: No such file or directory
builder for '/nix/store/7aca9sxlamx0qdiaqqpd3hc8wkfq5mc5-bazel-0.13.0.drv' failed with exit code 127
[31;1merror:[0m build of '/nix/store/7aca9sxlamx0qdiaqqpd3hc8wkfq5mc5-bazel-0.13.0.drv' failed
```
