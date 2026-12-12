From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python3Packages.python-discovery: undo rebuild on Linux
Date: Sat, 12 Dec 2026 15:20:25 +0000
Message-ID: <601400.patch.3b192323b670@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/3b192323b670b1501406d81660dd537ab113bf04
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152025.hfa66QT4dkCYGMWgn011LRHn3LLtoN-ZXDmMuqD39Hs@z>

---
 .../python-modules/python-discovery/default.nix      | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-discovery/default.nix b/pkgs/development/python-modules/python-discovery/default.nix
index 8b9a26bfe820..277cec9c7abb 100644
--- a/pkgs/development/python-modules/python-discovery/default.nix
+++ b/pkgs/development/python-modules/python-discovery/default.nix
@@ -50,10 +50,14 @@ buildPythonPackage (finalAttrs: {
     vermin
   ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    # PermissionError: [Errno 13] Permission denied
-    "test_shim_unsearchable_directory_is_skipped"
-  ];
+  disabledTests =
+    if stdenv.hostPlatform.isDarwin then
+      [
+        # PermissionError: [Errno 13] Permission denied
+        "test_shim_unsearchable_directory_is_skipped"
+      ]
+    else
+      null;
 
   meta = {
     description = "Python interpreter discovery";
