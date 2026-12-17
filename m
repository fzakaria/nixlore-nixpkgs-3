From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zensical: 0.1.6 -> 0.1.7
Date: Thu, 17 Dec 2026 23:35:41 +0000
Message-ID: <603998.patch.51a47fa32e5e@nixpkgs.nixlore.dev>
In-Reply-To: <603998@nixpkgs.nixlore.dev>
References: <603998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603998/commits/51a47fa32e5eb4de2a9d013371a461b350c895cf
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zensical/zensical/compare/v0.1.6...v0.1.7

Changelog: https://github.com/zensical/zensical/releases/tag/v0.1.7
---
 pkgs/development/python-modules/zensical/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/zensical/default.nix b/pkgs/development/python-modules/zensical/default.nix
index 270d2c0218af..7010796d81c6 100644
--- a/pkgs/development/python-modules/zensical/default.nix
+++ b/pkgs/development/python-modules/zensical/default.nix
@@ -24,19 +24,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zensical";
-  version = "0.1.6";
+  version = "0.1.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zensical";
     repo = "zensical";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-o3MYMbEvVhm4vLBA776RTEErVqBO5CRXSk/+a9dE29M=";
+    hash = "sha256-NgLzcaJ8JLFt+EhEH+GzUw/pWmD2oJpmY/+1HdVO0fE=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-5QUr/cJe02Avi42gX+kWM7T8zkE/ZyGiL0Jn1yHQVJA=";
+    hash = "sha256-H6zZOgMk57PzraePQ5qZ7wigqhON7oMehd5EOOKxCUw=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -46,13 +46,13 @@ buildPythonPackage (finalAttrs: {
 
   ui = buildPythonPackage (finalAttrs: {
     pname = "zensical-ui";
-    version = "0.0.45";
+    version = "0.0.46";
     pyproject = true;
     src = fetchFromGitHub {
       owner = "zensical";
       repo = "ui";
       rev = "v${finalAttrs.version}";
-      hash = "sha256-gOtf3vmgMizODby7fw6rbzdJ3ZutvNOaQP4vhEFDJF8=";
+      hash = "sha256-KcDV05Mm/14goeg8BjSLz8WMPiKkPzRjO6PxYOU8l+k=";
     };
     build-system = [ hatchling ];
   });
