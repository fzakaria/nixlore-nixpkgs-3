From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] transifex-client: Fix build after updated dependencies
Date: Sat, 17 Aug 2019 20:08:05 +0000
Message-ID: <66789.patch.7bccf729e85a@nixpkgs.nixlore.dev>
In-Reply-To: <66789@nixpkgs.nixlore.dev>
References: <66789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66789/commits/7bccf729e85afaa646865a0d3d5653cf5b329bcf
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 13c701e47649b89caf2d7f54911f6fcd242c8b55)
---
 pkgs/tools/text/transifex-client/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/text/transifex-client/default.nix b/pkgs/tools/text/transifex-client/default.nix
index 376f8ca9f70a..c765a801348a 100644
--- a/pkgs/tools/text/transifex-client/default.nix
+++ b/pkgs/tools/text/transifex-client/default.nix
@@ -1,12 +1,12 @@
 { stdenv, buildPythonApplication, fetchPypi
-, python-slugify, requests, urllib3 }:
+, python-slugify, requests, urllib3, six }:
 
 buildPythonApplication rec {
   pname = "transifex-client";
   version = "0.13.6";
 
   propagatedBuildInputs = [
-    urllib3 requests python-slugify
+    urllib3 requests python-slugify six
   ];
 
   src = fetchPypi {
@@ -15,7 +15,9 @@ buildPythonApplication rec {
   };
 
   prePatch = ''
-    substituteInPlace requirements.txt --replace "urllib3<1.24" "urllib3<2.0"
+    substituteInPlace requirements.txt --replace "urllib3<1.24" "urllib3<2.0" \
+      --replace "six==1.11.0" "six<2.0.0" \
+      --replace "python-slugify==1.2.6" "python-slugify<3.0.0"
   '';
 
   # Requires external resources
