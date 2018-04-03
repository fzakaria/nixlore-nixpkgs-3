From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] bazel, tensorflow: enable Darwin source build
Date: Tue, 03 Apr 2018 21:56:29 +0000
Message-ID: <37608.c378412412@nixpkgs.nixlore.dev>
In-Reply-To: <37608@nixpkgs.nixlore.dev>
References: <37608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37608#issuecomment-378412412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37608&attempt_id=b4a77d36-6e91-42a7-99d5-d8595bd2069b)

Attempted: bazel

Partial log (click to expand)
```
ld: warning: object file (bazel-out/host/bin/src/main/tools/_objs/linux-sandbox/src/main/tools/dummy-sandbox.o) was built for newer OSX version (10.13) than being linked (10.10)
INFO: From Linking src/main/tools/build-runfiles [for host]:
ld: warning: object file (bazel-out/host/bin/src/main/tools/_objs/build-runfiles/src/main/tools/build-runfiles.o) was built for newer OSX version (10.13) than being linked (10.10)
[460 / 501] Compiling third_party/protobuf/3.4.0/src/google/protobuf/descriptor.cc [for host]; 45s local ... (8 actions running)
INFO: From Linking third_party/protobuf/3.4.0/libprotobuf.a [for host]:
/Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/ranlib: file: bazel-out/host/bin/third_party/protobuf/3.4.0/libprotobuf.a(gzip_stream.o) has no symbols
/Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/ranlib: file: bazel-out/host/bin/third_party/protobuf/3.4.0/libprotobuf.a(error_listener.o) has no symbols
[503 / 543] Compiling external/com_google_protobuf/src/google/protobuf/compiler/cpp/cpp_primitive_field.cc [for host]; 5s local ... (8 actions running)
building of '/nix/store/qq2nbfqzx0s02sz57x0kbgv939lnhj64-bazel-0.11.1.drv' timed out after 1800 seconds
[31;1merror:[0m build of '/nix/store/qq2nbfqzx0s02sz57x0kbgv939lnhj64-bazel-0.11.1.drv' failed
```
