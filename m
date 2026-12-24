From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] binary-object-scanner: rename pname, modernize
Date: Thu, 24 Dec 2026 20:51:50 +0000
Message-ID: <607039.patch.5f892945b65b@nixpkgs.nixlore.dev>
In-Reply-To: <607039@nixpkgs.nixlore.dev>
References: <607039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607039/commits/5f892945b65b3452f1ecabded45cd7de2415b6de
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bi/binary-object-scanner/package.nix      | 34 ++++++++++++-------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/bi/binary-object-scanner/package.nix b/pkgs/by-name/bi/binary-object-scanner/package.nix
index e110461a69f7..b5077ecf6fc5 100644
--- a/pkgs/by-name/bi/binary-object-scanner/package.nix
+++ b/pkgs/by-name/bi/binary-object-scanner/package.nix
@@ -1,41 +1,51 @@
 {
   lib,
+  fetchFromGitHub,
   buildDotnetModule,
   dotnetCorePackages,
-  fetchFromGitHub,
+  nix-update-script,
 }:
 
-buildDotnetModule rec {
-  pname = "BinaryObjectScanner";
+buildDotnetModule (finalAttrs: {
+  pname = "binary-object-scanner";
   version = "3.3.4";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "SabreTools";
     repo = "BinaryObjectScanner";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-FiSBJO4ic/KjokUEP0uB1WNfFRcOWH/x0y9yJMKnl4Q=";
   };
 
-  dotnet-sdk = dotnetCorePackages.sdk_9_0;
   dotnet-runtime = dotnetCorePackages.runtime_9_0;
+  dotnet-sdk = dotnetCorePackages.sdk_9_0;
+
   dotnetFlags = [ "-p:TargetFramework=net9.0" ];
+
+  executables = [
+    "ProtectionScan"
+    "ExtractionTool"
+  ];
+
   nugetDeps = ./deps.json;
 
   projectFile = [
     "ProtectionScan/ProtectionScan.csproj"
     "ExtractionTool/ExtractionTool.csproj"
   ];
-  executables = [
-    "ProtectionScan"
-    "ExtractionTool"
-  ];
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
+    description = "Copy protection, packer, and archive scanner";
     homepage = "https://github.com/SabreTools/BinaryObjectScanner";
-    description = "C# protection, packer, and archive scanning library. Provides ProtectionScan and ExtractionTool";
+    changelog = "https://github.com/SabreTools/BinaryObjectScanner/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hughobrien ];
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
+    platforms = lib.platforms.unix;
     mainProgram = "ProtectionScan";
   };
-}
+})
