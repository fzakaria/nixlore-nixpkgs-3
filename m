From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zensical: 0.1.8 -> 0.1.9
Date: Sat, 02 Jan 2027 03:38:55 +0000
Message-ID: <610415.patch.a0c543a7fca1@nixpkgs.nixlore.dev>
In-Reply-To: <610415@nixpkgs.nixlore.dev>
References: <610415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610415/commits/a0c543a7fca163840979e032939a5ed8b79cbd22
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zensical/zensical/compare/v0.1.8...v0.1.9

Changelog: https://github.com/zensical/zensical/releases/tag/v0.1.9
---
 pkgs/development/python-modules/zensical/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/zensical/default.nix b/pkgs/development/python-modules/zensical/default.nix
index f6b69d1352ec..ec3e44882972 100644
--- a/pkgs/development/python-modules/zensical/default.nix
+++ b/pkgs/development/python-modules/zensical/default.nix
@@ -24,19 +24,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zensical";
-  version = "0.1.8";
+  version = "0.1.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zensical";
     repo = "zensical";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-xSH/qygVCgGVtbnULIDA2JEbu5WZDTGz5InOoNBU58I=";
+    hash = "sha256-e3oQsAoStn3Wo3lO9Y4vD7G+YRsVgfLEGazEYzoSkXM=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-pjlhB1x/uB5ySQ7lpEf1ryMTVsMcvubK+siqPyLuJQY=";
+    hash = "sha256-USEYjSX6dEWmOU/WBXK44Q6Gvj1vNQES3NjItOvLY1o=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -46,13 +46,13 @@ buildPythonPackage (finalAttrs: {
 
   ui = buildPythonPackage (finalAttrs: {
     pname = "zensical-ui";
-    version = "0.0.47";
+    version = "0.0.48";
     pyproject = true;
     src = fetchFromGitHub {
       owner = "zensical";
       repo = "ui";
       rev = "v${finalAttrs.version}";
-      hash = "sha256-+atxYeC4++QUqZjllUMuVpPO1XSpZBwEOngtUrIw0Ac=";
+      hash = "sha256-b9nMxX2nv04sUbaCQpdfqo1ZA1KpAMapcgrpAfeN6MU=";
     };
     build-system = [ hatchling ];
   });
