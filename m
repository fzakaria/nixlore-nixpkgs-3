From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_latest: 2.1.0 -> 3.0.0
Date: Thu, 14 May 2020 18:37:57 +0000
Message-ID: <85356.c628816575@nixpkgs.nixlore.dev>
In-Reply-To: <85356@nixpkgs.nixlore.dev>
References: <85356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85356#issuecomment-628816575
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I never managed to figure out the reason behind this error on ofborg:

```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qfsz9zn71803bhwqzr8fmhkcbfp58762-bazel-watcher-0.10.3
shrinking /nix/store/qfsz9zn71803bhwqzr8fmhkcbfp58762-bazel-watcher-0.10.3/bin/ibazel
cannot find section .dynamic
strip is /nix/store/sq2b0dqlq243mqn4ql5h36xmpplyy20k-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qfsz9zn71803bhwqzr8fmhkcbfp58762-bazel-watcher-0.10.3/bin
patching script interpreter paths in /nix/store/qfsz9zn71803bhwqzr8fmhkcbfp58762-bazel-watcher-0.10.3
checking for references to /build/ in /nix/store/qfsz9zn71803bhwqzr8fmhkcbfp58762-bazel-watcher-0.10.3...
cannot find section .dynamic
error: build of '/nix/store/i33llps78bk1145jmkjx5vlmdg0fmamr-bazel-test-shebangs.drv' failed
```

I switched to using bazelisk from nix and instead of bazel, and letting bazelisk get bazel, so I closed this PR so other people wouldn't get blocked on it and could start their own attempts to upgrade.
