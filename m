From: "Uri Baghin" <uri@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envoy: 1.3.0 -> 1.11.1
Date: Mon, 23 Sep 2019 06:47:39 +0000
Message-ID: <69279.patch.a2ea9714f19d@nixpkgs.nixlore.dev>
In-Reply-To: <69279@nixpkgs.nixlore.dev>
References: <69279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69279/commits/a2ea9714f19d5821736dfdc5f797d2d7f241b210
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-bazel-package/default.nix           |  13 ++
 pkgs/tools/networking/envoy/default.nix       | 116 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 131 insertions(+)
 create mode 100644 pkgs/tools/networking/envoy/default.nix

diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
index a1a38484386d..702c12776c71 100644
--- a/pkgs/build-support/build-bazel-package/default.nix
+++ b/pkgs/build-support/build-bazel-package/default.nix
@@ -77,6 +77,11 @@ in stdenv.mkDerivation (fBuildAttrs // {
       # For example, in Tensorflow-gpu build:
       # platforms -> NIX_BUILD_TOP/tmp/install/35282f5123611afa742331368e9ae529/_embedded_binaries/platforms
       find $bazelOut/external -maxdepth 1 -type l | while read symlink; do
+        # There is a top level symlink that points to the source directory, we need to keep that
+        target="$(readlink "$symlink")"
+        if [[ "$target" == "$NIX_BUILD_TOP/source" ]]; then
+          continue
+        fi
         name="$(basename "$symlink")"
         rm "$symlink" "$bazelOut/external/@$name.marker"
       done
@@ -146,6 +151,14 @@ in stdenv.mkDerivation (fBuildAttrs // {
     done
     '' + ''
 
+    BAZEL_USE_CPP_ONLY_TOOLCHAIN=1 \
+    USER=homeless-shelter \
+    bazel \
+      --output_base="$bazelOut" \
+      --output_user_root="$bazelUserRoot" \
+      sync \
+      --configure
+
     BAZEL_USE_CPP_ONLY_TOOLCHAIN=1 \
     USER=homeless-shelter \
     bazel \
diff --git a/pkgs/tools/networking/envoy/default.nix b/pkgs/tools/networking/envoy/default.nix
new file mode 100644
index 000000000000..9d9b8e128e49
--- /dev/null
+++ b/pkgs/tools/networking/envoy/default.nix
@@ -0,0 +1,116 @@
+{ stdenv, lib, fetchFromGitHub, pkgconfig, buildBazelPackage, git
+, go, autoconf, automake, cmake, libtool, python, ninja
+}:
+
+buildBazelPackage rec {
+  name = "envoy-${version}";
+  version = "1.11.1";
+  rev = "e349fb6139e4b7a59a9a359be0ea45dd61e589c5";
+
+  src = fetchFromGitHub {
+    owner = "envoyproxy";
+    repo = "envoy";
+    rev = "v${version}";
+    sha256 = "09mgb5xlxws8w379wrw1fw5w7adgpsnj5zwa9f1cbwqjdxgzjhg4";
+  };
+
+  nativeBuildInputs = [ autoconf automake cmake git go libtool ninja python ];
+
+  bazelTarget = "//source/exe:envoy";
+
+  dontUseCmakeConfigure = true;
+
+  fetchAttrs = {
+    preBuild = ''
+      patchShebangs .
+
+      # tell rules_go to use the Go binary found in the PATH
+      sed -e 's:go_register_toolchains(go_version = GO_VERSION):go_register_toolchains(go_version = "host"):g' -i WORKSPACE
+    '';
+
+    preInstall = ''
+      # Remove the go_sdk (it's just a copy of the go derivation) and all
+      # references to it from the marker files. Bazel does not need to download
+      # this sdk because we have patched the WORKSPACE file to point to the one
+      # currently present in PATH. Without removing the go_sdk from the marker
+      # file, the hash of it will change anytime the Go derivation changes and
+      # that would lead to impurities in the marker files which would result in
+      # a different sha256 for the fetch phase.
+      rm -rf $bazelOut/external/{go_sdk,\@go_sdk.marker}
+      sed -e '/^FILE:@go_sdk.*/d' -i $bazelOut/external/\@*.marker
+
+      # Remove the gazelle tools, they contain go binaries that are built
+      # non-deterministically. As long as the gazelle version matches the tools
+      # should be equivalent.
+      rm -rf $bazelOut/external/{bazel_gazelle_go_repository_tools,\@bazel_gazelle_go_repository_tools.marker}
+      sed -e '/^FILE:@bazel_gazelle_go_repository_tools.*/d' -i $bazelOut/external/\@*.marker
+
+      # Remove the autoconf caches
+      rm -rf $bazelOut/external/com_github_gperftools_gperftools/autom4te.cache
+      sed -e '/^FILE:@com_github_gperftools_gperftools/autom4te.cache.*/d' -i $bazelOut/external/\@*.marker
+    '';
+
+    sha256 = "1sq8qdbg8f94dbyc607xpq2yrhw61j3yxq6kggywp6fbbg89fh55";
+  };
+
+  buildAttrs = {
+    preBuild = ''
+      patchShebangs .
+      patchShebangs $bazelOut/external
+
+      # pass in the commit explicitly so it doesn't try to use git to find it out
+      # this has to be the commit id and not any other string as it is passed to
+      # the linker via --build-id
+      cat > SOURCE_VERSION <<EOF
+      ${rev}
+      EOF
+
+      # pass in the paths to rules_foreign_cc as custom toolchains to work around
+      # https://github.com/bazelbuild/rules_foreign_cc/issues/225
+      cat >> BUILD <<EOF
+      load("@rules_foreign_cc//tools/build_defs/native_tools:native_tools_toolchain.bzl", "native_tool_toolchain")
+
+      native_tool_toolchain(
+          name = "nix_cmake",
+          path = "${cmake}/bin/cmake",
+          visibility = ["//visibility:public"],
+      )
+      toolchain(
+          name = "nix_cmake_toolchain",
+          toolchain = ":nix_cmake",
+          toolchain_type = "@rules_foreign_cc//tools/build_defs:cmake_toolchain",
+      )
+
+      native_tool_toolchain(
+          name = "nix_ninja",
+          path = "${ninja}/bin/ninja",
+          visibility = ["//visibility:public"],
+      )
+      toolchain(
+          name = "nix_ninja_toolchain",
+          toolchain = ":nix_ninja",
+          toolchain_type = "@rules_foreign_cc//tools/build_defs:ninja_toolchain",
+      )
+      EOF
+
+      sed -e 's;rules_foreign_cc_dependencies();rules_foreign_cc_dependencies(["//:nix_cmake_toolchain", "//:nix_ninja_toolchain"]);g' -i WORKSPACE
+
+      # tell rules_go to use the Go binary found in the PATH
+      sed -e 's;go_register_toolchains(go_version = GO_VERSION);go_register_toolchains(go_version = "host");g' -i WORKSPACE
+
+    '';
+
+    installPhase = ''
+      mkdir -p $out/bin
+      mv bazel-bin/source/exe/envoy-static $out/bin/envoy
+    '';
+  };
+
+  meta = with lib; {
+    description = "Cloud-native high-performance edge/middle/service proxy";
+    homepage = "https://www.envoyproxy.io/";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ cstrahan ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6a3bd68294a..4e0a3f51281c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2970,6 +2970,8 @@ in
 
   entr = callPackage ../tools/misc/entr { };
 
+  envoy = callPackage ../tools/networking/envoy { };
+
   eot_utilities = callPackage ../tools/misc/eot-utilities { };
 
   eplot = callPackage ../tools/graphics/eplot { };
