From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bazel fails to build due to missing symbol com.google.protobuf.ProtocolStringList
Date: Fri, 05 Jun 2015 16:00:54 +0000
Message-ID: <8194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8194
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
% nix-env -iA nixpkgs.bazel
installing ‘bazel-20150326.981b7bc1’
these derivations will be built:
  /nix/store/fijfxkrbc29fbqz2s017jrdcfx2pwxmw-bazel-20150326.981b7bc1.drv
building path(s) ‘/nix/store/16b80ympqg53ck9qv55h8yyrbhnrqzc2-bazel-20150326.981b7bc1’
unpacking sources
unpacking source archive /nix/store/fwg97l6ljarp0zb2sqgb0d44bylyvz4g-bazel-981b7bc1-src
source root is bazel-981b7bc1-src
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
Compiling Java stubs for protocol buffers...
Compiling Bazel Java code...
src/main/java/com/google/devtools/build/lib/server/signal/InterruptSignalHandler.java:19: warning: Signal is internal proprietary API and may be removed in a future release
import sun.misc.Signal;
               ^
src/main/java/com/google/devtools/build/lib/server/signal/InterruptSignalHandler.java:20: warning: SignalHandler is internal proprietary API and may be removed in a future release
import sun.misc.SignalHandler;
               ^
output/src/com/google/devtools/build/lib/query2/proto/proto2api/Build.java:173: error: cannot find symbol
    public com.google.protobuf.ProtocolStringList
                              ^
  symbol:   class ProtocolStringList
  location: package com.google.protobuf
output/src/com/google/devtools/build/lib/query2/proto/proto2api/Build.java:202: error: cannot find symbol
    public com.google.protobuf.ProtocolStringList
                              ^
  symbol:   class ProtocolStringList
  location: package com.google.protobuf
output/src/com/google/devtools/build/lib/query2/proto/proto2api/Build.java:18: error: cannot find symbol
    com.google.protobuf.ProtocolStringList
                       ^
  symbol:   class ProtocolStringList
  location: package com.google.protobuf
...
```

CC @rbvermaa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8194
