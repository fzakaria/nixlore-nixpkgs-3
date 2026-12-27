From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] Revert "python3Packages.jaraco-path: avoid rebuilds on non-darwin platforms"
Date: Sun, 27 Dec 2026 00:45:07 +0000
Message-ID: <607833.patch.8e8b3ac14078@nixpkgs.nixlore.dev>
In-Reply-To: <607833@nixpkgs.nixlore.dev>
References: <607833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607833/commits/8e8b3ac14078b7bd8c8a6a2794cbfed4a78dffa5
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b20f8bfbe7546d4bbabf32f4a4a0bb85d7f694dd.
---
 .../python-modules/jaraco-path/default.nix           | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/jaraco-path/default.nix b/pkgs/development/python-modules/jaraco-path/default.nix
index c849c161a920..990cead42bab 100644
--- a/pkgs/development/python-modules/jaraco-path/default.nix
+++ b/pkgs/development/python-modules/jaraco-path/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
 
   # Depend on pyobjc-framework-Cocoa on macOS
   # https://github.com/jaraco/jaraco.path/pull/10
-  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+  patches = [
     ./darwin-pyobjc-framework-Cocoa.patch
   ];
 
@@ -38,13 +38,9 @@ buildPythonPackage rec {
 
   # test_is_hidden_Darwin assumes ~/Library exists and is hidden, which is not
   # true in the Nix build sandbox.
-  disabledTests =
-    if stdenv.hostPlatform.isDarwin then
-      [
-        "test_is_hidden_Darwin"
-      ]
-    else
-      null;
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    "test_is_hidden_Darwin"
+  ];
 
   meta = {
     changelog = "https://github.com/jaraco/jaraco.path/blob/${src.tag}/NEWS.rst";
