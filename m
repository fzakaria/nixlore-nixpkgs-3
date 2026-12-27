From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mopidy-tidal: 0.3.12 -> 0.3.14
Date: Sun, 27 Dec 2026 15:11:12 +0000
Message-ID: <608092.patch.b28d6170a622@nixpkgs.nixlore.dev>
In-Reply-To: <608092@nixpkgs.nixlore.dev>
References: <608092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608092/commits/b28d6170a6226d4307b31a03b90005173ca6820d
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/tidal.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/tidal.nix b/pkgs/applications/audio/mopidy/tidal.nix
index 7d52906b9b5f..a23e4e3fc6a4 100644
--- a/pkgs/applications/audio/mopidy/tidal.nix
+++ b/pkgs/applications/audio/mopidy/tidal.nix
@@ -7,17 +7,17 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "Mopidy-Tidal";
-  version = "0.3.12";
+  version = "0.3.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "EbbLabs";
     repo = "mopidy-tidal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1u1MMLtVNZkVhmUr5DW34TlJ2s/YGRKXjqi+SrtClR4=";
+    hash = "sha256-eJq9sm5J8tJ4qg8PZxDKCLSnccl2KVpIhsPehiP6RT0=";
   };
 
-  build-system = [ python3Packages.poetry-core ];
+  build-system = [ python3Packages.uv-build ];
 
   dependencies = [
     mopidy
@@ -25,10 +25,19 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
+    httpx
+    pytest-asyncio
+    pytest-cases
+    pytest-cov-stub
+    pytest-httpserver
     pytest-mock
+    pytestCheckHook
+    trustme
   ];
 
+  # the playback proxy tests bind to localhost
+  __darwinAllowLocalNetworking = true;
+
   enabledTestPaths = [ "tests/" ];
 
   meta = {
