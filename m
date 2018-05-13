From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 0.12.0 -> 0.13.0
Date: Sun, 13 May 2018 14:06:52 +0000
Message-ID: <40205.c388629420@nixpkgs.nixlore.dev>
In-Reply-To: <40205@nixpkgs.nixlore.dev>
References: <40205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40205#issuecomment-388629420
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this when I try to build this on NixOS:

```
ERROR: /tmp/nix-build-bazel-0.13.0.drv-0/third_party/grpc/BUILD:51:1: Creating runfiles tree bazel-out/host/bin/third_party/grpc/cpp_plugin.runfiles [for host] failed (Exit 127): build-runfiles failed: error executing command
  (cd /tmp/bazel_hLCMGkTp/out/execroot/io_bazel && \
  exec env - \
  _bin/build-runfiles bazel-out/host/bin/third_party/grpc/cpp_plugin.runfiles_manifest bazel-out/host/bin/third_party/grpc/cpp_plugin.runfiles)
[2 / 6] //third_party/grpc:cpp_plugin; 0s local
/tmp/bazel_hLCMGkTp/out/execroot/io_bazel/_bin/build-runfiles: line 2: mkdir: command not found
/tmp/bazel_hLCMGkTp/out/execroot/io_bazel/_bin/build-runfiles: line 3: cp: command not found
```

See my PR for a different approach to have Bazel find coreutils: #40424.
