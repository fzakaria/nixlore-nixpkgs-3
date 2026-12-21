From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] qui: stop skipping TestRollback
Date: Mon, 21 Dec 2026 23:17:36 +0000
Message-ID: <605759.patch.dc3f0066dc9e@nixpkgs.nixlore.dev>
In-Reply-To: <605759@nixpkgs.nixlore.dev>
References: <605759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605759/commits/dc3f0066dc9eacae52d4bfa7f7b8487a7ed2cc13
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221231736.wBSQ5r6IH0Bo-cSrpm530tXHBUULVI5Wi9QisATHlO8@z>

Assisted-by: OpenCode (Claude Opus 5.5)
---
 pkgs/by-name/qu/qui/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 1aba04d8217c..f3df0eb1dbbb 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -87,11 +87,17 @@ buildGo127Module (finalAttrs: {
     export TMPDIR="$(realpath /tmp)"
   '';
 
-  checkFlags = [
-    # TestRollback fails in the sandbox. The capture tests need go-qbittorrent
-    # fixtures from the module cache, which go mod vendor does not include.
-    "-skip=TestRollback|^(TestStatusRuleMatchesQBittorrent|TestCategoryAndTagRulesMatchQBittorrent|TestCapabilityTableMatchesCaptures)$"
-  ];
+  checkFlags =
+    let
+      # The capture tests find go-qbittorrent's fixtures with `go list -m`,
+      # which reports no module directory in vendor mode.
+      skippedTests = [
+        "TestCapabilityTableMatchesCaptures"
+        "TestCategoryAndTagRulesMatchQBittorrent"
+        "TestStatusRuleMatchesQBittorrent"
+      ];
+    in
+    [ "-skip=^${lib.join "$|^" skippedTests}$" ];
 
   nativeInstallCheckInputs = [
     versionCheckHook
