From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] import the package from github.com/kalbasit/bazel-reproducible/nixos and downgrade deps to work with bazel 0.13.0
Date: Sat, 14 Jul 2018 01:23:14 +0000
Message-ID: <43507.patch.71a2b7072aa4@nixpkgs.nixlore.dev>
In-Reply-To: <43507@nixpkgs.nixlore.dev>
References: <43507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43507/commits/71a2b7072aa4759fbd58e7e958edcd42eb3d1c5d
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/bazel/.gitignore                 |   3 +
 pkgs/test/bazel/.tool-versions             |   1 +
 pkgs/test/bazel/BUILD.bazel                |  40 ++++++
 pkgs/test/bazel/WORKSPACE                  | 138 +++++++++++++++++++++
 pkgs/test/bazel/bazel-bazel                |   1 +
 pkgs/test/bazel/bazel-bin                  |   1 +
 pkgs/test/bazel/bazel-genfiles             |   1 +
 pkgs/test/bazel/bazel-out                  |   1 +
 pkgs/test/bazel/bazel-testlogs             |   1 +
 pkgs/test/bazel/default.nix                |  21 ++++
 pkgs/test/bazel/nixpkgs-version.json       |   7 ++
 pkgs/test/bazel/rules_go/BUILD.bazel       |  14 +++
 pkgs/test/bazel/rules_go/nixos.go          |   3 +
 pkgs/test/bazel/rules_go/nixos_test.go     |  10 ++
 pkgs/test/bazel/rules_nodejs/BUILD.bazel   |  17 +++
 pkgs/test/bazel/rules_nodejs/index.js      |  10 ++
 pkgs/test/bazel/rules_nodejs/index.spec.js |  13 ++
 pkgs/test/bazel/rules_nodejs/package.json  |   6 +
 pkgs/test/bazel/rules_nodejs/yarn.lock     |  80 ++++++++++++
 pkgs/test/bazel/shell.nix                  |  34 +++++
 pkgs/test/default.nix                      |   2 +
 21 files changed, 404 insertions(+)
 create mode 100644 pkgs/test/bazel/.gitignore
 create mode 100644 pkgs/test/bazel/.tool-versions
 create mode 100644 pkgs/test/bazel/BUILD.bazel
 create mode 100644 pkgs/test/bazel/WORKSPACE
 create mode 120000 pkgs/test/bazel/bazel-bazel
 create mode 120000 pkgs/test/bazel/bazel-bin
 create mode 120000 pkgs/test/bazel/bazel-genfiles
 create mode 120000 pkgs/test/bazel/bazel-out
 create mode 120000 pkgs/test/bazel/bazel-testlogs
 create mode 100644 pkgs/test/bazel/default.nix
 create mode 100644 pkgs/test/bazel/nixpkgs-version.json
 create mode 100644 pkgs/test/bazel/rules_go/BUILD.bazel
 create mode 100644 pkgs/test/bazel/rules_go/nixos.go
 create mode 100644 pkgs/test/bazel/rules_go/nixos_test.go
 create mode 100644 pkgs/test/bazel/rules_nodejs/BUILD.bazel
 create mode 100644 pkgs/test/bazel/rules_nodejs/index.js
 create mode 100644 pkgs/test/bazel/rules_nodejs/index.spec.js
 create mode 100644 pkgs/test/bazel/rules_nodejs/package.json
 create mode 100644 pkgs/test/bazel/rules_nodejs/yarn.lock
 create mode 100644 pkgs/test/bazel/shell.nix

diff --git a/pkgs/test/bazel/.gitignore b/pkgs/test/bazel/.gitignore
new file mode 100644
index 000000000000..b616d6ef3c96
--- /dev/null
+++ b/pkgs/test/bazel/.gitignore
@@ -0,0 +1,3 @@
+node_modules
+vendor
+bazel-*/
diff --git a/pkgs/test/bazel/.tool-versions b/pkgs/test/bazel/.tool-versions
new file mode 100644
index 000000000000..c61be1e08c00
--- /dev/null
+++ b/pkgs/test/bazel/.tool-versions
@@ -0,0 +1 @@
+bazel 0.13.0
diff --git a/pkgs/test/bazel/BUILD.bazel b/pkgs/test/bazel/BUILD.bazel
new file mode 100644
index 000000000000..57f3cae924f7
--- /dev/null
+++ b/pkgs/test/bazel/BUILD.bazel
@@ -0,0 +1,40 @@
+# gazelle:exclude vendor
+# gazelle:exclude node_modules
+
+#
+# Golang
+#
+
+load("@bazel_gazelle//:def.bzl", "gazelle")
+
+gazelle(
+    name = "gazelle",
+    command = "fix",
+    external = "external",
+    extra_args = [
+        "-build_file_name",
+        "BUILD.bazel",
+    ],
+    prefix = "github.com/NixOS/nixpkgs/pkgs/test/bazel",
+)
+
+#
+# Typescript
+#
+
+exports_files([
+    "tsconfig.json",
+    "package.json",
+])
+
+#
+# Tools
+#
+
+load("@com_github_bazelbuild_buildtools//buildifier:def.bzl", "buildifier")
+
+buildifier(
+    name = "buildifier",
+)
+
+# packages
diff --git a/pkgs/test/bazel/WORKSPACE b/pkgs/test/bazel/WORKSPACE
new file mode 100644
index 000000000000..9672fc0ac5b4
--- /dev/null
+++ b/pkgs/test/bazel/WORKSPACE
@@ -0,0 +1,138 @@
+workspace(name = "nix_test")
+
+load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")
+load("@bazel_tools//tools/build_defs/repo:git.bzl", "git_repository")
+
+#
+# Golang
+#
+
+http_archive(
+    name = "io_bazel_rules_go",
+    sha256 = "8b68d0630d63d95dacc0016c3bb4b76154fe34fca93efd65d1c366de3fcb4294",
+    url = "https://github.com/bazelbuild/rules_go/releases/download/0.12.1/rules_go-0.12.1.tar.gz",
+)
+
+http_archive(
+    name = "bazel_gazelle",
+    sha256 = "ddedc7aaeb61f2654d7d7d4fd7940052ea992ccdb031b8f9797ed143ac7e8d43",
+    url = "https://github.com/bazelbuild/bazel-gazelle/releases/download/0.12.0/bazel-gazelle-0.12.0.tar.gz",
+)
+
+#
+# Node
+#
+
+http_archive(
+    name = "build_bazel_rules_nodejs",
+    sha256 = "6139762b62b37c1fd171d7f22aa39566cb7dc2916f0f801d505a9aaf118c117f",
+    strip_prefix = "rules_nodejs-0.9.1",
+    url = "https://github.com/bazelbuild/rules_nodejs/archive/0.9.1.zip",
+)
+
+#
+# WebTesting
+#
+
+http_archive(
+    name = "io_bazel_rules_webtesting",
+    sha256 = "15703fdc1db604a56c59196d7ff0467e99ede2623dcd92d0b3ea3544d2841982",
+    strip_prefix = "rules_webtesting-ffdfc36c9ef0c096c05ebf7d898233bc491f4746",
+    url = "https://github.com/bazelbuild/rules_webtesting/archive/ffdfc36c9ef0c096c05ebf7d898233bc491f4746.zip",
+)
+
+#
+# Typescript
+#
+
+http_archive(
+    name = "build_bazel_rules_typescript",
+    sha256 = "90aa6e1996a14cedfbe64445d5dcf8bbaeec8292cbb177bc9002e77543bc731f",
+    strip_prefix = "rules_typescript-0.14.0",
+    url = "https://github.com/bazelbuild/rules_typescript/archive/0.14.0.zip",
+)
+
+#
+# Golang
+#
+
+load(
+    "@io_bazel_rules_go//go:def.bzl",
+    "go_register_toolchains",
+    "go_rules_dependencies",
+)
+
+#
+# Tools
+#
+
+http_archive(
+    name = "com_github_bazelbuild_buildtools",
+    sha256 = "ec495cbd19238c9dc488fd65ca1fee56dcb1a8d6d56ee69a49f2ebe69826c261",
+    strip_prefix = "buildtools-0.12.0",
+    url = "https://github.com/bazelbuild/buildtools/archive/0.12.0.zip",
+)
+
+go_rules_dependencies()
+
+# The Go version here must match the version in .tool-versions
+go_register_toolchains(go_version = "1.10.3")
+
+load(
+    "@bazel_gazelle//:deps.bzl",
+    "gazelle_dependencies",
+)
+
+gazelle_dependencies()
+
+#
+# Node
+#
+
+load("@build_bazel_rules_nodejs//:defs.bzl", "node_repositories", "yarn_install")
+
+# NOTE: this rule installs nodejs, npm, and yarn, but does NOT install
+# your npm dependencies into your node_modules folder.
+# You must still run the package manager to do this.
+node_repositories(
+    node_version = "8.11.1",
+    package_json = [
+        "//rules_nodejs:package.json",
+    ],
+    yarn_version = "1.6.0",
+)
+
+yarn_install(
+    name = "root_node_modules",
+    package_json = "//rules_nodejs:package.json",
+    yarn_lock = "//rules_nodejs:yarn.lock",
+)
+
+#
+# WebTesting
+#
+
+load("@io_bazel_rules_webtesting//web:repositories.bzl", "browser_repositories", "web_test_repositories")
+
+web_test_repositories()
+
+browser_repositories(
+    chromium = False,
+    firefox = False,
+)
+
+#
+# Typescript
+#
+
+load("@build_bazel_rules_typescript//:defs.bzl", "ts_setup_workspace")
+
+ts_setup_workspace()
+
+#
+# Tools
+#
+
+load("@com_github_bazelbuild_buildtools//buildifier:deps.bzl", "buildifier_dependencies")
+
+buildifier_dependencies()
diff --git a/pkgs/test/bazel/bazel-bazel b/pkgs/test/bazel/bazel-bazel
new file mode 120000
index 000000000000..2591c78b256f
--- /dev/null
+++ b/pkgs/test/bazel/bazel-bazel
@@ -0,0 +1 @@
+/home/kalbasit/.cache/bazel/_bazel_kalbasit/61aa1d2a671723c542d4a1c85ce4fd35/execroot/nix_test
\ No newline at end of file
diff --git a/pkgs/test/bazel/bazel-bin b/pkgs/test/bazel/bazel-bin
new file mode 120000
index 000000000000..d9de66953ab6
--- /dev/null
+++ b/pkgs/test/bazel/bazel-bin
@@ -0,0 +1 @@
+/home/kalbasit/.cache/bazel/_bazel_kalbasit/61aa1d2a671723c542d4a1c85ce4fd35/execroot/nix_test/bazel-out/k8-fastbuild/bin
\ No newline at end of file
diff --git a/pkgs/test/bazel/bazel-genfiles b/pkgs/test/bazel/bazel-genfiles
new file mode 120000
index 000000000000..226d53acb907
--- /dev/null
+++ b/pkgs/test/bazel/bazel-genfiles
@@ -0,0 +1 @@
+/home/kalbasit/.cache/bazel/_bazel_kalbasit/61aa1d2a671723c542d4a1c85ce4fd35/execroot/nix_test/bazel-out/k8-fastbuild/genfiles
\ No newline at end of file
diff --git a/pkgs/test/bazel/bazel-out b/pkgs/test/bazel/bazel-out
new file mode 120000
index 000000000000..fa2e8de4a79b
--- /dev/null
+++ b/pkgs/test/bazel/bazel-out
@@ -0,0 +1 @@
+/home/kalbasit/.cache/bazel/_bazel_kalbasit/61aa1d2a671723c542d4a1c85ce4fd35/execroot/nix_test/bazel-out
\ No newline at end of file
diff --git a/pkgs/test/bazel/bazel-testlogs b/pkgs/test/bazel/bazel-testlogs
new file mode 120000
index 000000000000..2f393e1e0153
--- /dev/null
+++ b/pkgs/test/bazel/bazel-testlogs
@@ -0,0 +1 @@
+/home/kalbasit/.cache/bazel/_bazel_kalbasit/61aa1d2a671723c542d4a1c85ce4fd35/execroot/nix_test/bazel-out/k8-fastbuild/testlogs
\ No newline at end of file
diff --git a/pkgs/test/bazel/default.nix b/pkgs/test/bazel/default.nix
new file mode 100644
index 000000000000..49a3f8f07abc
--- /dev/null
+++ b/pkgs/test/bazel/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, pkgs }:
+
+stdenv.mkDerivation rec {
+  name = "bazel-test";
+
+  buildInputs = with pkgs; [ bazel python2Full python3Full ];
+
+  src = ./.;
+
+  buildPhase = ''
+    echo pwd >> /tmp/log
+    pwd >> /tmp/log
+    echo ls -la >> /tmp/log
+    ls -la >> /tmp/log
+
+    export TMPDIR=/tmp/.bazel-$UID
+
+    printf "running bazel //:gazelle... " >&2
+    bazel --output_user_root=$TMPDIR/.bazel run //:gazelle
+  '';
+}
diff --git a/pkgs/test/bazel/nixpkgs-version.json b/pkgs/test/bazel/nixpkgs-version.json
new file mode 100644
index 000000000000..3552603857d1
--- /dev/null
+++ b/pkgs/test/bazel/nixpkgs-version.json
@@ -0,0 +1,7 @@
+{
+  "url": "https://github.com/nixos/nixpkgs-channels.git",
+  "rev": "2a8a5533d18b22ed983a1fe526ec16b801cbcd97",
+  "date": "2018-07-08T17:34:15+02:00",
+  "sha256": "1lxhr6gbr1slv5db12s729f6880sgsmmrw82japmsihfl24rqak4",
+  "fetchSubmodules": false
+}
diff --git a/pkgs/test/bazel/rules_go/BUILD.bazel b/pkgs/test/bazel/rules_go/BUILD.bazel
new file mode 100644
index 000000000000..db0a723d09ab
--- /dev/null
+++ b/pkgs/test/bazel/rules_go/BUILD.bazel
@@ -0,0 +1,14 @@
+load("@io_bazel_rules_go//go:def.bzl", "go_library", "go_test")
+
+go_library(
+    name = "go_default_library",
+    srcs = ["nixos.go"],
+    importpath = "github.com/kalbasit/bazel-reproducible/nixos",
+    visibility = ["//visibility:public"],
+)
+
+go_test(
+    name = "go_default_test",
+    srcs = ["nixos_test.go"],
+    embed = [":go_default_library"],
+)
diff --git a/pkgs/test/bazel/rules_go/nixos.go b/pkgs/test/bazel/rules_go/nixos.go
new file mode 100644
index 000000000000..afcd3abd12e6
--- /dev/null
+++ b/pkgs/test/bazel/rules_go/nixos.go
@@ -0,0 +1,3 @@
+package nixos
+
+func Add(x, y int) int { return x + y }
diff --git a/pkgs/test/bazel/rules_go/nixos_test.go b/pkgs/test/bazel/rules_go/nixos_test.go
new file mode 100644
index 000000000000..b8069f646050
--- /dev/null
+++ b/pkgs/test/bazel/rules_go/nixos_test.go
@@ -0,0 +1,10 @@
+package nixos
+
+import "testing"
+
+func TestAdd(t *testing.T) {
+
+	if want, got := 3, Add(1, 2); want != got {
+		t.Errorf("Add(1, 2): want %d got %d", want, got)
+	}
+}
diff --git a/pkgs/test/bazel/rules_nodejs/BUILD.bazel b/pkgs/test/bazel/rules_nodejs/BUILD.bazel
new file mode 100644
index 000000000000..a0227208db01
--- /dev/null
+++ b/pkgs/test/bazel/rules_nodejs/BUILD.bazel
@@ -0,0 +1,17 @@
+load("@build_bazel_rules_nodejs//:defs.bzl", "jasmine_node_test")
+
+# This is like a "js_library", but there are no actions to run on JS files so a
+# filegroup is semantically equivalent.
+filegroup(
+    name = "program",
+    srcs = ["index.js"],
+)
+
+jasmine_node_test(
+    name = "test",
+    srcs = glob(["*.spec.js"]),
+    node_modules = "@root_node_modules//:node_modules",
+    deps = [
+        ":program",
+    ],
+)
diff --git a/pkgs/test/bazel/rules_nodejs/index.js b/pkgs/test/bazel/rules_nodejs/index.js
new file mode 100644
index 000000000000..4adc8decfe9c
--- /dev/null
+++ b/pkgs/test/bazel/rules_nodejs/index.js
@@ -0,0 +1,10 @@
+function increment(n) {
+  return n + 1;
+}
+
+function decrement(n) {
+  return n - 1;
+}
+
+exports.increment = increment;
+exports.decrement = decrement;
diff --git a/pkgs/test/bazel/rules_nodejs/index.spec.js b/pkgs/test/bazel/rules_nodejs/index.spec.js
new file mode 100644
index 000000000000..cd7fd5ff71de
--- /dev/null
+++ b/pkgs/test/bazel/rules_nodejs/index.spec.js
@@ -0,0 +1,13 @@
+const {increment,decrement} = require('./index');
+
+describe('incrementing', () => {
+  it('should do that', () => {
+    expect(increment(1)).toBe(2);
+  });
+});
+
+describe('decrementing', () => {
+  it('should do that', () => {
+    expect(decrement(1)).toBe(0);
+  });
+});
diff --git a/pkgs/test/bazel/rules_nodejs/package.json b/pkgs/test/bazel/rules_nodejs/package.json
new file mode 100644
index 000000000000..7415ba9a364b
--- /dev/null
+++ b/pkgs/test/bazel/rules_nodejs/package.json
@@ -0,0 +1,6 @@
+{
+  "description": "runtime dependencies for program example",
+  "devDependencies": {
+    "jasmine": "~2.8.0"
+  }
+}
diff --git a/pkgs/test/bazel/rules_nodejs/yarn.lock b/pkgs/test/bazel/rules_nodejs/yarn.lock
new file mode 100644
index 000000000000..dcd40c71ab02
--- /dev/null
+++ b/pkgs/test/bazel/rules_nodejs/yarn.lock
@@ -0,0 +1,80 @@
+# THIS IS AN AUTOGENERATED FILE. DO NOT EDIT THIS FILE DIRECTLY.
+# yarn lockfile v1
+
+
+balanced-match@^1.0.0:
+  version "1.0.0"
+  resolved "https://registry.yarnpkg.com/balanced-match/-/balanced-match-1.0.0.tgz#89b4d199ab2bee49de164ea02b89ce462d71b767"
+
+brace-expansion@^1.1.7:
+  version "1.1.11"
+  resolved "https://registry.yarnpkg.com/brace-expansion/-/brace-expansion-1.1.11.tgz#3c7fcbf529d87226f3d2f52b966ff5271eb441dd"
+  dependencies:
+    balanced-match "^1.0.0"
+    concat-map "0.0.1"
+
+concat-map@0.0.1:
+  version "0.0.1"
+  resolved "https://registry.yarnpkg.com/concat-map/-/concat-map-0.0.1.tgz#d8a96bd77fd68df7793a73036a3ba0d5405d477b"
+
+exit@^0.1.2:
+  version "0.1.2"
+  resolved "https://registry.yarnpkg.com/exit/-/exit-0.1.2.tgz#0632638f8d877cc82107d30a0fff1a17cba1cd0c"
+
+fs.realpath@^1.0.0:
+  version "1.0.0"
+  resolved "https://registry.yarnpkg.com/fs.realpath/-/fs.realpath-1.0.0.tgz#1504ad2523158caa40db4a2787cb01411994ea4f"
+
+glob@^7.0.6:
+  version "7.1.2"
+  resolved "https://registry.yarnpkg.com/glob/-/glob-7.1.2.tgz#c19c9df9a028702d678612384a6552404c636d15"
+  dependencies:
+    fs.realpath "^1.0.0"
+    inflight "^1.0.4"
+    inherits "2"
+    minimatch "^3.0.4"
+    once "^1.3.0"
+    path-is-absolute "^1.0.0"
+
+inflight@^1.0.4:
+  version "1.0.6"
+  resolved "https://registry.yarnpkg.com/inflight/-/inflight-1.0.6.tgz#49bd6331d7d02d0c09bc910a1075ba8165b56df9"
+  dependencies:
+    once "^1.3.0"
+    wrappy "1"
+
+inherits@2:
+  version "2.0.3"
+  resolved "https://registry.yarnpkg.com/inherits/-/inherits-2.0.3.tgz#633c2c83e3da42a502f52466022480f4208261de"
+
+jasmine-core@~2.8.0:
+  version "2.8.0"
+  resolved "https://registry.yarnpkg.com/jasmine-core/-/jasmine-core-2.8.0.tgz#bcc979ae1f9fd05701e45e52e65d3a5d63f1a24e"
+
+jasmine@~2.8.0:
+  version "2.8.0"
+  resolved "https://registry.yarnpkg.com/jasmine/-/jasmine-2.8.0.tgz#6b089c0a11576b1f16df11b80146d91d4e8b8a3e"
+  dependencies:
+    exit "^0.1.2"
+    glob "^7.0.6"
+    jasmine-core "~2.8.0"
+
+minimatch@^3.0.4:
+  version "3.0.4"
+  resolved "https://registry.yarnpkg.com/minimatch/-/minimatch-3.0.4.tgz#5166e286457f03306064be5497e8dbb0c3d32083"
+  dependencies:
+    brace-expansion "^1.1.7"
+
+once@^1.3.0:
+  version "1.4.0"
+  resolved "https://registry.yarnpkg.com/once/-/once-1.4.0.tgz#583b1aa775961d4b113ac17d9c50baef9dd76bd1"
+  dependencies:
+    wrappy "1"
+
+path-is-absolute@^1.0.0:
+  version "1.0.1"
+  resolved "https://registry.yarnpkg.com/path-is-absolute/-/path-is-absolute-1.0.1.tgz#174b9268735534ffbc7ace6bf53a5a9e1b5c5f5f"
+
+wrappy@1:
+  version "1.0.2"
+  resolved "https://registry.yarnpkg.com/wrappy/-/wrappy-1.0.2.tgz#b5243d8f3ec1aa35f1364605bc0d1036e30ab69f"
diff --git a/pkgs/test/bazel/shell.nix b/pkgs/test/bazel/shell.nix
new file mode 100644
index 000000000000..57a8f6175057
--- /dev/null
+++ b/pkgs/test/bazel/shell.nix
@@ -0,0 +1,34 @@
+let
+  hostPkgs = import <nixpkgs> {};
+  # Look here for information about how to generate `nixpkgs-version.json`.
+  #  → https://nixos.wiki/wiki/FAQ/Pinning_Nixpkgs
+  pinnedVersion = hostPkgs.lib.importJSON ./nixpkgs-version.json;
+  pinnedPkgs = hostPkgs.fetchFromGitHub {
+    owner = "NixOS";
+    repo = "nixpkgs-channels";
+    inherit (pinnedVersion) rev sha256;
+  };
+
+  bazel = (import pinnedPkgs {}).bazel.overrideAttrs (oa: rec {
+    version = "0.14.1";
+    src = builtins.fetchurl {
+      url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-dist.zip";
+      sha256 = "0980zd7w2bbk6x7rjbvkdfkc31dzv600lvqf35x7mbhq4vcdr76l";
+    };
+  });
+in
+
+# This allows overriding nixpkgs by passing `--arg nixpkgs ...`
+{ nixpkgs ? import pinnedPkgs {} }:
+
+nixpkgs.mkShell {
+  buildInputs = with nixpkgs; [
+    bazel
+    go
+    jq
+    nodejs-8_x
+    python2Full
+    python3Full
+    yarn
+  ];
+}
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 38f6cb8e564e..1b3dba579546 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -3,6 +3,8 @@
 with pkgs;
 
 {
+  bazel = callPackage ./bazel {  };
+
   cc-wrapper = callPackage ./cc-wrapper { };
   cc-wrapper-gcc = callPackage ./cc-wrapper { stdenv = gccStdenv; };
   cc-wrapper-gcc7 = callPackage ./cc-wrapper { stdenv = gcc7Stdenv; };
