From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/57] phpExtensions.datadog_trace: 2.0.0 -> 2.1.2
Date: Sat, 26 Dec 2026 21:42:04 +0000
Message-ID: <607782.patch.a8aeb5d05774@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/a8aeb5d057743ae96b672207c6effb45210ebf8f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7289d2819540ba74374f6819331be7f1a7f9ccc1)
---
 pkgs/development/php-packages/datadog_trace/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
index a781b001975c..6c67de2b3a93 100644
--- a/pkgs/development/php-packages/datadog_trace/default.nix
+++ b/pkgs/development/php-packages/datadog_trace/default.nix
@@ -18,19 +18,19 @@
 
 buildPecl (finalAttrs: {
   pname = "ddtrace";
-  version = "2.0.0";
+  version = "2.1.2";
 
   src = fetchFromGitHub {
     owner = "DataDog";
     repo = "dd-trace-php";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-9MTIbbV/JnSTSerHpJIReeTZtW1lxIIeXCGR9RaCZG4=";
+    hash = "sha256-x/9lAXefiCTNZNDpWv5EZekguU3Ee7YACZ6LaGcRYXc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-97PlYf9KY0C+J1HYkJM/oqAjxwz+c8cYtF53L4EvE5I=";
+    hash = "sha256-DPeFJc9HxWrixh5n7Dy2Eh/lJt7ojltjZi1VFOvtHMc=";
   };
 
   env = {
