From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandoc-drawio-filter: 1.1 -> 1.2
Date: Sat, 26 Dec 2026 12:19:18 +0000
Message-ID: <607618.patch.fe7f5aa87315@nixpkgs.nixlore.dev>
In-Reply-To: <607618@nixpkgs.nixlore.dev>
References: <607618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607618/commits/fe7f5aa87315be8664fc4021eb63a0134da44934
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream now declares the correct version in pyproject.toml. Use the setuptools backend and run the new pytest suite.

Diff: https://github.com/tfc/pandoc-drawio-filter/compare/1.1...1.2
---
 pkgs/by-name/pa/pandoc-drawio-filter/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pa/pandoc-drawio-filter/package.nix b/pkgs/by-name/pa/pandoc-drawio-filter/package.nix
index dad4b5e784be..9b4326e34315 100644
--- a/pkgs/by-name/pa/pandoc-drawio-filter/package.nix
+++ b/pkgs/by-name/pa/pandoc-drawio-filter/package.nix
@@ -9,26 +9,30 @@
 }:
 
 let
-  version = "1.1";
+  version = "1.2";
 
   src = fetchFromGitHub {
     owner = "tfc";
     repo = "pandoc-drawio-filter";
-    rev = version;
-    sha256 = "sha256-2XJSAfxqEmmamWIAM3vZqi0mZjUUugmR3zWw8Imjadk=";
+    tag = version;
+    hash = "sha256-Xe+WhlMu8p+pa/c+oe3yuvqKYx6FTjxHlAhE4GRacF0=";
   };
 
   pandoc-drawio-filter = python3Packages.buildPythonApplication {
-    format = "setuptools";
     pname = "pandoc-drawio-filter";
 
     inherit src version;
+    pyproject = true;
 
-    propagatedBuildInputs = [
+    build-system = [ python3Packages.setuptools ];
+
+    dependencies = [
       drawio-headless
       python3Packages.pandocfilters
     ];
 
+    nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
     passthru.tests.example-doc =
       let
         env = {
