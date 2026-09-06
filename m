From: "Joseph Fox-Rabinovitz" <joseph.fox-rabinovitz@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcap-cli: add passthru.tests.full
Date: Sun, 06 Sep 2026 22:25:21 +0000
Message-ID: <560711.patch.15e46a8f6846@nixpkgs.nixlore.dev>
In-Reply-To: <560711@nixpkgs.nixlore.dev>
References: <560711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560711/commits/15e46a8f68468ceb820f9ab5d0018a7c2914bb96
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcap-cli/package.nix | 39 +++++++++++++++++++++++-----
 1 file changed, 33 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mc/mcap-cli/package.nix b/pkgs/by-name/mc/mcap-cli/package.nix
index 9512ed3b65ca..1235152ff731 100644
--- a/pkgs/by-name/mc/mcap-cli/package.nix
+++ b/pkgs/by-name/mc/mcap-cli/package.nix
@@ -70,12 +70,39 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ''
   );
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--use-github-releases"
-      "--version-regex"
-      "releases/mcap-cli/v(.*)"
-    ];
+  passthru = {
+    # The .bag, .db3 and .mcap fixtures are Git LFS pointers in the source tarball;
+    # fetch the payloads separately so tests.full can run the skipped tests.
+    testFixtures = fetchFromGitHub {
+      owner = "foxglove";
+      repo = "mcap";
+      inherit (finalAttrs.src) tag;
+      sparseCheckout = [
+        "go/ros/testdata"
+        "testdata/bags"
+        "testdata/db3"
+        "tests/conformance/data"
+      ];
+      fetchLFS = true;
+      hash = "sha256-lhErIL0hW/XFo8WWTtAc0LewtFFDzX8QvdKksngk2Ow=";
+    };
+    tests.full = finalAttrs.finalPackage.overrideAttrs {
+      # clear the list of skipped tests
+      checkFlags = [ ];
+      # Replace the Git LFS pointer files with the real fixtures. preCheck runs at the
+      # source root, before cargoCheckHook enters buildAndTestSubdir, so the copy lands
+      # at the repo-relative paths the tests read.
+      preCheck = ''
+        cp -rf --no-preserve=mode ${finalAttrs.passthru.testFixtures}/. .
+      '';
+    };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--use-github-releases"
+        "--version-regex"
+        "releases/mcap-cli/v(.*)"
+      ];
+    };
   };
 
   meta = {
