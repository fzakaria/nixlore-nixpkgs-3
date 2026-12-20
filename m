From: "DarkOnion0" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appflowy: 0.15.1 -> 0.15.3
Date: Sun, 20 Dec 2026 13:26:11 +0000
Message-ID: <605063.patch.783a0b99b626@nixpkgs.nixlore.dev>
In-Reply-To: <605063@nixpkgs.nixlore.dev>
References: <605063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605063/commits/783a0b99b626ccdfaa07249ac456824e2930ee24
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/appflowy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/appflowy/package.nix b/pkgs/by-name/ap/appflowy/package.nix
index e51d6f36e041..351f23e9cb9b 100644
--- a/pkgs/by-name/ap/appflowy/package.nix
+++ b/pkgs/by-name/ap/appflowy/package.nix
@@ -22,11 +22,11 @@ let
     {
       x86_64-linux = {
         urlSuffix = "linux-x86_64.tar.gz";
-        hash = "sha256-SLGfDKr+dmRIxU+iguJComdfaPuwoIOQlkXf7v17p8I=";
+        hash = "sha256-AbgDBZPknGEzOAKAaEPZ086KEmtxa3CIKiiQg3aqcCU=";
       };
       aarch64-darwin = {
         urlSuffix = "macos-universal.zip";
-        hash = "sha256-R6pSJLcWW4ieEjQq4y/NufE4IroIX3iCNXgxNXg2Rzk=";
+        hash = "sha256-VZyvUJ33/uXba4rheOMzqfRWjiU1uhfMPOiPAmMMpkg=";
       };
     }
     ."${stdenvNoCC.hostPlatform.system}"
@@ -34,7 +34,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "appflowy";
-  version = "0.15.1";
+  version = "0.15.3";
 
   src = fetchzip {
     url = "https://github.com/AppFlowy-IO/appflowy/releases/download/${finalAttrs.version}/AppFlowy-${finalAttrs.version}-${dist.urlSuffix}";
