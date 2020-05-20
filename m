From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-watcher: 0.13.0 -> 0.13.1
Date: Wed, 20 May 2020 15:08:20 +0000
Message-ID: <88244.c631535362@nixpkgs.nixlore.dev>
In-Reply-To: <88244@nixpkgs.nixlore.dev>
References: <88244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88244#issuecomment-631535362
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce locally, seems like `external/zlib/BUILD.bazel` has different permissions on darwin:
```
$ diffoscope /nix/store/1vdxxpdx2scvawaadvvcjr1nycd3j7fg-bazel-watcher-0.13.1-deps.tar.gz /nix/store/si88z1jhazilpc4f7hfrv99ph2x44cmw-bazel-watcher-0.13.1-deps.tar.gz
--- /nix/store/1vdxxpdx2scvawaadvvcjr1nycd3j7fg-bazel-watcher-0.13.1-deps.tar.gz
+++ /nix/store/si88z1jhazilpc4f7hfrv99ph2x44cmw-bazel-watcher-0.13.1-deps.tar.gz
│   --- 1vdxxpdx2scvawaadvvcjr1nycd3j7fg-bazel-watcher-0.13.1-deps.tar
├── +++ si88z1jhazilpc4f7hfrv99ph2x44cmw-bazel-watcher-0.13.1-deps.tar
│ ├── file list
│ │ @@ -7805,15 +7805,15 @@
│ │  -rwxrwxr-x   0        0        0  5889400 1970-01-01 00:00:01.000000 external/rules_python/tools/piptool.par
│ │  drwxr-xr-x   0        0        0        0 1970-01-01 00:00:01.000000 external/rules_python/tools/update_tools/
│ │  -rw-rw-r--   0        0        0     1758 1970-01-01 00:00:01.000000 external/rules_python/tools/update_tools/Dockerfile
│ │  -rwxrwxr-x   0        0        0  1396310 1970-01-01 00:00:01.000000 external/rules_python/tools/whltool.par
│ │  -rwxrwxr-x   0        0        0      755 1970-01-01 00:00:01.000000 external/rules_python/update_docs.sh
│ │  -rwxrwxr-x   0        0        0     1136 1970-01-01 00:00:01.000000 external/rules_python/update_tools.sh
│ │  drwxr-xr-x   0        0        0        0 1970-01-01 00:00:01.000000 external/zlib/
│ │ -lrwxrwxrwx   0        0        0        0 1970-01-01 00:00:01.000000 external/zlib/BUILD.bazel -> NIX_BUILD_TOP/output/external/com_google_protobuf/third_party/zlib.BUILD
│ │ +lrwxr-xr-x   0        0        0        0 1970-01-01 00:00:01.000000 external/zlib/BUILD.bazel -> NIX_BUILD_TOP/output/external/com_google_protobuf/third_party/zlib.BUILD
│ │  -rw-r--r--   0        0        0     8099 1970-01-01 00:00:01.000000 external/zlib/CMakeLists.txt
│ │  -rw-r--r--   0        0        0    78553 1970-01-01 00:00:01.000000 external/zlib/ChangeLog
│ │  -rw-r--r--   0        0        0    16573 1970-01-01 00:00:01.000000 external/zlib/FAQ
│ │  -rw-r--r--   0        0        0     1988 1970-01-01 00:00:01.000000 external/zlib/INDEX
│ │  -rw-r--r--   0        0        0      100 1970-01-01 00:00:01.000000 external/zlib/Makefile
│ │  -rw-r--r--   0        0        0    13680 1970-01-01 00:00:01.000000 external/zlib/Makefile.in
│ │  -rw-r--r--   0        0        0     5187 1970-01-01 00:00:01.000000 external/zlib/README
```
 I'll try to fix it later
