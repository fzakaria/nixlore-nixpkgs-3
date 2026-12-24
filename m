From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.starlette: 1.10.0 -> 1.11.2
Date: Thu, 24 Dec 2026 00:52:52 +0000
Message-ID: <606722.patch.a737aa22523d@nixpkgs.nixlore.dev>
In-Reply-To: <606722@nixpkgs.nixlore.dev>
References: <606722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606722/commits/a737aa22523da4101f04d03b7ab192c097f0ef88
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #606447
---
 .../development/python-modules/starlette/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/starlette/default.nix b/pkgs/development/python-modules/starlette/default.nix
index 78a3e9efc631..51a46e34061e 100644
--- a/pkgs/development/python-modules/starlette/default.nix
+++ b/pkgs/development/python-modules/starlette/default.nix
@@ -5,6 +5,7 @@
 
   # build-system
   hatchling,
+  uv-dynamic-versioning,
 
   # dependencies
   anyio,
@@ -29,17 +30,20 @@
 
 buildPythonPackage rec {
   pname = "starlette";
-  version = "1.10.0";
+  version = "1.11.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kludex";
     repo = "starlette";
     tag = version;
-    hash = "sha256-9Ti2ktDNfZcG1gVccew06ascsBtUUTGp9ZEJoe0f/aM=";
+    hash = "sha256-CFaFTJc3qemzCW8VJpZWmli9xwGG3FY8b1O/Sk2yx84=";
   };
 
-  build-system = [ hatchling ];
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
 
   dependencies = [ anyio ];
 
@@ -67,7 +71,7 @@ buildPythonPackage rec {
   };
 
   meta = {
-    changelog = "https://github.com/Kludex/starlette/blob/${src.tag}/docs/release-notes.md";
+    changelog = "https://github.com/Kludex/starlette/releases/tag/${src.tag}";
     downloadPage = "https://github.com/Kludex/starlette";
     homepage = "https://starlette.dev";
     description = "Little ASGI framework that shines";
