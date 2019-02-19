From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel-watcher 0.9.0 broken in macOS
Date: Tue, 19 Feb 2019 00:57:08 +0000
Message-ID: <55991.c464936480@nixpkgs.nixlore.dev>
In-Reply-To: <55991@nixpkgs.nixlore.dev>
References: <55991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55991#issuecomment-464936480
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sandbox build produces a completely different error, at least with that invocation:

```
$ nix-build --option sandbox true --option extra-sandbox-paths '/System/Library/Frameworks /System/Library/PrivateFrameworks /usr/lib' -A bazel-watcher
these derivations will be built:
  /nix/store/3szr4fqdm07mcz0lnz4canfdyrk4s9mk-bazel-watcher-0.9.0.drv
building '/nix/store/3szr4fqdm07mcz0lnz4canfdyrk4s9mk-bazel-watcher-0.9.0.drv'...
unpacking sources
unpacking source archive /nix/store/c74w8zsmhzv1avc3fxn970vmlm224lgr-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
patching script interpreter paths in .
./release/release.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vj780k1siv86v2ih0lq7r5qv1y6al7di-bash-4.4-p23/bin/bash"
Extracting Bazel installation...
Starting local Bazel server and connecting to it...
Server crashed during startup. Now printing /private/var/folders/0d/f45mrlw51yj0fn50bs44xych0000gn/T/nix-build-bazel-watcher-0.9.0.drv-0/output/server/jvm.out
WARNING: An illegal reflective access operation has occurred
WARNING: Illegal reflective access by com.google.protobuf.UnsafeUtil (file:/private/var/folders/0d/f45mrlw51yj0fn50bs44xych0000gn/T/nix-build-bazel-watcher-0.9.0.drv-0/tmp/install/db8acf2bdac1e026a3edb285dfb8bceb/_embedded_binaries/A-server.jar) to field java.nio.Buffer.address
WARNING: Please consider reporting this to the maintainers of com.google.protobuf.UnsafeUtil
WARNING: Use --illegal-access=warn to enable warnings of further illegal reflective access operations
WARNING: All illegal access operations will be denied in a future release
I/O Error: Failed to bind
builder for '/nix/store/3szr4fqdm07mcz0lnz4canfdyrk4s9mk-bazel-watcher-0.9.0.drv' failed with exit code 37
error: build of '/nix/store/3szr4fqdm07mcz0lnz4canfdyrk4s9mk-bazel-watcher-0.9.0.drv' failed
```
