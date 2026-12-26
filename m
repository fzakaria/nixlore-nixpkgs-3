From: "Maxime Morize" <maximemorize@g.ucla.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] waypaper: 2.8 -> 2.9
Date: Sat, 26 Dec 2026 01:41:45 +0000
Message-ID: <607469.patch.0e65cdb69a2c@nixpkgs.nixlore.dev>
In-Reply-To: <607469@nixpkgs.nixlore.dev>
References: <607469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607469/commits/0e65cdb69a2cda11eff9f7e4929ee121d721961d
X-GitHub-Login: AshamedConsequence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted hardcoding the revision number to using the tag.
---
 pkgs/by-name/wa/waypaper/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/waypaper/package.nix b/pkgs/by-name/wa/waypaper/package.nix
index 94fe078ea704..b0fcc52f6c6a 100644
--- a/pkgs/by-name/wa/waypaper/package.nix
+++ b/pkgs/by-name/wa/waypaper/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "waypaper";
-  version = "2.8";
+  version = "2.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anufrievroman";
     repo = "waypaper";
-    rev = "17f60be4c6abc5ab9c5d4837d930015661ccdd3d";
-    hash = "sha256-HkWsffcK/FjXeyzp948xhvMbrdrBcGwkuTI9O16OWbo=";
+    tag = finalAttrs.version;
+    hash = "sha256-WrtbA1V+JBimr+VR0rOf/FFT6tzUXCvV8Ut8O1M2ElQ=";
   };
 
   nativeBuildInputs = [
@@ -64,6 +64,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     maintainers = with lib.maintainers; [
       prince213
       totalchaos
+      AshamedConsequence
     ];
     platforms = lib.platforms.linux;
   };
