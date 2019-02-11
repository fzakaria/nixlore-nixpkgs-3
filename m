From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel: set BAZEL_USE_CPP_ONLY_TOOLCHAIN=1 on Darwin
Date: Mon, 11 Feb 2019 21:15:40 +0000
Message-ID: <55582.patch.d5f49ed6c773@nixpkgs.nixlore.dev>
In-Reply-To: <55582@nixpkgs.nixlore.dev>
References: <55582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55582/commits/d5f49ed6c773d9aab0c63f504ef40b81960fc287
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bazel/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
index 75ab82a0ac62..afc3e114ef97 100644
--- a/pkgs/development/tools/build-managers/bazel/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/default.nix
@@ -256,7 +256,12 @@ stdenv.mkDerivation rec {
     cp scripts/packages/bazel.sh $out/bin/bazel
     mv output/bazel $out/bin/bazel-real
 
-    wrapProgram "$out/bin/bazel" --add-flags --server_javabase="${runJdk}"
+    # Wrap bazel and set BAZEL_USE_CPP_ONLY_TOOLCHAIN=1 which is necessary on
+    # Darwin to disable Bazel's Xcode toolchain detection which would configure
+    # compilers and linkers from Xcode instead of from PATH. This flag is no-op
+    # on Linux machines.
+    wrapProgram "$out/bin/bazel" --add-flags --server_javabase="${runJdk}" \
+      --set BAZEL_USE_CPP_ONLY_TOOLCHAIN 1
 
     # shell completion files
     mkdir -p $out/share/bash-completion/completions $out/share/zsh/site-functions
