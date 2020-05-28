From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 3
Date: Thu, 28 May 2020 15:32:44 +0000
Message-ID: <87726.c635423397@nixpkgs.nixlore.dev>
In-Reply-To: <87726@nixpkgs.nixlore.dev>
References: <87726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87726#issuecomment-635423397
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-build --keep-failed

Already did that, but this does not contain the /build files:
```
$ ls -l /tmp/nix-build-bazel-3.1.0.drv-0/bazel_src
...
lrwxrwxrwx  1 nixbld1 nixbld     43 May 28 16:15 bazel-bazel_src -> /build/bazel_CicdGTsu/out/execroot/io_bazel
lrwxrwxrwx  1 nixbld1 nixbld     64 May 28 16:15 bazel-bin -> /build/bazel_CicdGTsu/out/execroot/io_bazel/bazel-out/k8-opt/bin
lrwxrwxrwx  1 nixbld1 nixbld     53 May 28 16:15 bazel-out -> /build/bazel_CicdGTsu/out/execroot/io_bazel/bazel-out
lrwxrwxrwx  1 nixbld1 nixbld     69 May 28 16:15 bazel-testlogs -> /build/bazel_CicdGTsu/out/execroot/io_bazel/bazel-out/k8-opt/testlogs
```
the symlinks are broken.
