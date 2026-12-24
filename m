From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zensical: 0.1.7 -> 0.1.8
Date: Thu, 24 Dec 2026 21:58:06 +0000
Message-ID: <607058.patch.823246860170@nixpkgs.nixlore.dev>
In-Reply-To: <607058@nixpkgs.nixlore.dev>
References: <607058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607058/commits/823246860170ac0073a602b8d54930136594958e
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zensical/zensical/compare/v0.1.7...v0.1.8

Changelog: https://github.com/zensical/zensical/releases/tag/v0.1.8
---
 pkgs/development/python-modules/zensical/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/zensical/default.nix b/pkgs/development/python-modules/zensical/default.nix
index 7010796d81c6..f6b69d1352ec 100644
--- a/pkgs/development/python-modules/zensical/default.nix
+++ b/pkgs/development/python-modules/zensical/default.nix
@@ -24,19 +24,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zensical";
-  version = "0.1.7";
+  version = "0.1.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zensical";
     repo = "zensical";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-NgLzcaJ8JLFt+EhEH+GzUw/pWmD2oJpmY/+1HdVO0fE=";
+    hash = "sha256-xSH/qygVCgGVtbnULIDA2JEbu5WZDTGz5InOoNBU58I=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-H6zZOgMk57PzraePQ5qZ7wigqhON7oMehd5EOOKxCUw=";
+    hash = "sha256-pjlhB1x/uB5ySQ7lpEf1ryMTVsMcvubK+siqPyLuJQY=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -46,13 +46,13 @@ buildPythonPackage (finalAttrs: {
 
   ui = buildPythonPackage (finalAttrs: {
     pname = "zensical-ui";
-    version = "0.0.46";
+    version = "0.0.47";
     pyproject = true;
     src = fetchFromGitHub {
       owner = "zensical";
       repo = "ui";
       rev = "v${finalAttrs.version}";
-      hash = "sha256-KcDV05Mm/14goeg8BjSLz8WMPiKkPzRjO6PxYOU8l+k=";
+      hash = "sha256-+atxYeC4++QUqZjllUMuVpPO1XSpZBwEOngtUrIw0Ac=";
     };
     build-system = [ hatchling ];
   });
