From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel: derivation includes a config file that is ignored and produces warning
Date: Thu, 18 Jul 2019 02:14:23 +0000
Message-ID: <65011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65011
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When running bazel-0.28 you get this warning:
```
WARNING: The following rc files are no longer being read, please transfer their contents or import their path into one of the standard rc files:
/nix/store/9lig7jvdsy6l97dj7p8w3761hylqfrpx-bazel-0.28.0/etc/bazelrc
```

That file was added in https://github.com/NixOS/nixpkgs/pull/63532 to fix https://github.com/NixOS/nixpkgs/issues/63096.

There are two possibilities:
1. #63096 has not regressed, so this file can be removed.
2. #63096 has regressed, so it needs to be fixed again in a different way.

### Steps to reproduce

```
MacBook-Pro-108:canva uri$ bazel version
WARNING: The following rc files are no longer being read, please transfer their contents or import their path into one of the standard rc files:
/nix/store/9lig7jvdsy6l97dj7p8w3761hylqfrpx-bazel-0.28.0/etc/bazelrc
Build label: 0.28.0- (@non-git)
Build target: bazel-out/darwin-opt/bin/src/main/java/com/google/devtools/build/lib/bazel/BazelServer_deploy.jar
Build time: Tue Jul 16 23:53:46 2019 (1563321226)
Build timestamp: 1563321226
Build timestamp as int: 1563321226
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65011
