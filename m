From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/37] phpExtensions.datadog_trace: 2.0.0 -> 2.1.2
Date: Fri, 25 Dec 2026 15:54:29 +0000
Message-ID: <607269.patch.7289d2819540@nixpkgs.nixlore.dev>
In-Reply-To: <607269@nixpkgs.nixlore.dev>
References: <607269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607269/commits/7289d2819540ba74374f6819331be7f1a7f9ccc1
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
