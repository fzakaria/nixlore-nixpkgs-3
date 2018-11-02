From: "backuitist" <backuitist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build bazel-deps
Date: Fri, 02 Nov 2018 10:41:45 +0000
Message-ID: <49640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49640
X-GitHub-Login: backuitist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
Extracting Bazel installation...
Starting local Bazel server and connecting to it...
Loading:
Loading: 0 packages loaded
ERROR: error loading package '': Encountered error while reading extension file 'scala/scala.bzl': no such package '@io_bazel_rules_scala//scala': Traceback (most recent call last):
        File "/build/output/external/bazel_tools/tools/build_defs/repo/git.bzl", line 166
                _clone_or_update(ctx)
        File "/build/output/external/bazel_tools/tools/build_defs/repo/git.bzl", line 72, in _clone_or_update
                fail(("error cloning %s:\n%s" % (ctx....)))
error cloning io_bazel_rules_scala:
+ cd /build/output/external
+ rm -rf /build/output/external/io_bazel_rules_scala /build/output/external/io_bazel_rules_scala
+ git clone git://github.com/bazelbuild/rules_scala /build/output/external/io_bazel_rules_scala
Cloning into '/build/output/external/io_bazel_rules_scala'...
fatal: unable to look up github.com (port 9418) (Name or service not known)
```

### Steps to reproduce

`nix-env -iA nixpkgs.bazel-deps`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.932.09195057114 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(bruno): `"nixpkgs-19.03pre156996.c70ad805d21, unstable-19.03pre157646.f129ed25a04"`
 - channels(root): `"nixos-18.09.932.09195057114"`
 - nixpkgs: `/home/bruno/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49640
