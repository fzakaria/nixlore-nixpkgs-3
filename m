From: "Andy Scott" <andy.g.scott@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bazel: add tests for boostrap script behavior
Date: Mon, 05 Nov 2018 19:20:53 +0000
Message-ID: <49799.patch.0ecde4713abe@nixpkgs.nixlore.dev>
In-Reply-To: <49799@nixpkgs.nixlore.dev>
References: <49799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49799/commits/0ecde4713abecf85bd8fbf6edc188314f88aa36f
X-GitHub-Login: andyscott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/bazel/default.nix    | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
index dcb9f5934368..935e262bb167 100644
--- a/pkgs/development/tools/build-managers/bazel/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/default.nix
@@ -200,6 +200,29 @@ stdenv.mkDerivation rec {
     cp scripts/zsh_completion/_bazel $out/share/zsh/site-functions/
   '';
 
+  doInstallCheck = true;
+  installCheckPhase = ''
+    export TEST_TMPDIR=$(pwd)
+
+    mkdir -p tools
+    touch tools/bazel
+    chmod +x tools/bazel
+
+    echo "#!/bin/bash -e" > tools/bazel
+    echo "exit 1" >> tools/bazel
+
+    ! $out/bin/bazel test --test_output=errors \
+        examples/cpp:hello-success_test \
+        examples/java-native/src/test/java/com/example/myproject:hello
+
+    echo "#!/bin/bash -e" > tools/bazel
+    echo "exec \"\$BAZEL_REAL\" \"\$@\"" >> tools/bazel
+
+    $out/bin/bazel test --test_output=errors \
+        examples/cpp:hello-success_test \
+        examples/java-native/src/test/java/com/example/myproject:hello
+  '';
+
   # Save paths to hardcoded dependencies so Nix can detect them.
   postFixup = ''
     mkdir -p $out/nix-support
