From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/52] phpPackages.phan: 6.0.11 -> 6.1.1
Date: Sun, 04 Oct 2026 18:44:10 +0000
Message-ID: <570239.patch.da5b1c3ed5e1@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/da5b1c3ed5e1db270d1875aeeb3c99e9fdca2ea6
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/phan/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/phan/default.nix b/pkgs/development/php-packages/phan/default.nix
index 0dd7dbf917c9..8f37d8bbdf32 100644
--- a/pkgs/development/php-packages/phan/default.nix
+++ b/pkgs/development/php-packages/phan/default.nix
@@ -8,16 +8,16 @@
 (php.withExtensions ({ enabled, all }: enabled ++ (with all; [ ast ]))).buildComposerProject2
   (finalAttrs: {
     pname = "phan";
-    version = "6.0.11";
+    version = "6.1.1";
 
     src = fetchFromGitHub {
       owner = "phan";
       repo = "phan";
       tag = finalAttrs.version;
-      hash = "sha256-d5tzO3N+47J2xwm2JRpEDOTrlYWyFHQc1jmS5ZiOr4A=";
+      hash = "sha256-pFvzQ+tKdTh4uhqdR1uwoTjQrFsAZ/RA0VvOAqj8WwY=";
     };
 
-    vendorHash = "sha256-+vOxTy889vLCflT1UyzMo0I7/1/OTUdphhSJTq2DfCk=";
+    vendorHash = "sha256-Ud9jUX7piEA3HBCPc52zr6x/EZrf0CTT1fwUKWHg8uI=";
 
     composerStrictValidation = false;
     doInstallCheck = true;
