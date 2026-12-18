From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.jaraco-path: avoid rebuilds on non-darwin platforms
Date: Fri, 18 Dec 2026 02:28:23 +0000
Message-ID: <604032.patch.b20f8bfbe754@nixpkgs.nixlore.dev>
In-Reply-To: <604032@nixpkgs.nixlore.dev>
References: <604032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604032/commits/b20f8bfbe7546d4bbabf32f4a4a0bb85d7f694dd
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jaraco-path/default.nix           | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jaraco-path/default.nix b/pkgs/development/python-modules/jaraco-path/default.nix
index 990cead42bab..c849c161a920 100644
--- a/pkgs/development/python-modules/jaraco-path/default.nix
+++ b/pkgs/development/python-modules/jaraco-path/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
 
   # Depend on pyobjc-framework-Cocoa on macOS
   # https://github.com/jaraco/jaraco.path/pull/10
-  patches = [
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
     ./darwin-pyobjc-framework-Cocoa.patch
   ];
 
@@ -38,9 +38,13 @@ buildPythonPackage rec {
 
   # test_is_hidden_Darwin assumes ~/Library exists and is hidden, which is not
   # true in the Nix build sandbox.
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    "test_is_hidden_Darwin"
-  ];
+  disabledTests =
+    if stdenv.hostPlatform.isDarwin then
+      [
+        "test_is_hidden_Darwin"
+      ]
+    else
+      null;
 
   meta = {
     changelog = "https://github.com/jaraco/jaraco.path/blob/${src.tag}/NEWS.rst";
