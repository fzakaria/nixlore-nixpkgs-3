From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] mspdebug: modernize
Date: Mon, 21 Dec 2026 08:33:06 +0000
Message-ID: <605385.patch.148f2b95bca7@nixpkgs.nixlore.dev>
In-Reply-To: <605385@nixpkgs.nixlore.dev>
References: <605385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605385/commits/148f2b95bca7067e3b0bf00ba3fc9fe0b0a87f07
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ms/mspdebug/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ms/mspdebug/package.nix b/pkgs/by-name/ms/mspdebug/package.nix
index ce3162fe9d03..ff340490c1e7 100644
--- a/pkgs/by-name/ms/mspdebug/package.nix
+++ b/pkgs/by-name/ms/mspdebug/package.nix
@@ -16,14 +16,17 @@ assert stdenv.hostPlatform.isDarwin -> hidapi != null && pkg-config != null;
 assert enableReadline -> readline != null;
 assert enableMspds -> mspds != null;
 
-stdenv.mkDerivation rec {
-  version = "0.26";
+stdenv.mkDerivation (finalAttrs: {
   pname = "mspdebug";
+  version = "0.26";
+
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "dlbeer";
     repo = "mspdebug";
-    rev = "v${version}";
-    sha256 = "sha256-4TisC0Nm3lYMWCJ3TtaHDAfLDejMQZJIruh2f7fCndU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4TisC0Nm3lYMWCJ3TtaHDAfLDejMQZJIruh2f7fCndU=";
   };
 
   enableParallelBuilding = true;
@@ -49,7 +52,7 @@ stdenv.mkDerivation rec {
   postFixup = lib.optionalString (enableMspds && stdenv.hostPlatform.isDarwin) ''
     # autoPatchelfHook only works on linux so...
     for dep in $runtimeDependencies; do
-      install_name_tool -add_rpath $dep/lib $out/bin/$pname
+      install_name_tool -add_rpath $dep/lib $out/bin/${finalAttrs.pname}
     done
   '';
 
@@ -64,8 +67,8 @@ stdenv.mkDerivation rec {
     description = "Free programmer, debugger, and gdb proxy for MSP430 MCUs";
     mainProgram = "mspdebug";
     homepage = "https://dlbeer.co.nz/mspdebug/";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ aerialx ];
   };
-}
+})
