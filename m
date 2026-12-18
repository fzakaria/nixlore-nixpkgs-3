From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/92] qui: 1.36.1 -> 1.38.0
Date: Fri, 18 Dec 2026 20:42:45 +0000
Message-ID: <604396.patch.8015ddfb9022@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/8015ddfb9022ad9f29615b8f1c1362ed40566642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 054c50b221db06a2f185030a8314aedb4c57a933)
---
 pkgs/by-name/qu/qui/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 3cc7b0d72336..bce1c30a627e 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -14,12 +14,12 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "qui";
-  version = "1.36.1";
+  version = "1.38.0";
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "qui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xsWSDXJAUHcK2x0+ljK372bB2FG4gvdr+713mypczTo=";
+    hash = "sha256-m3ZhBtjl9aUIp1L3bMff7AvDU/TlA0KVoRDW191cbj4=";
   };
 
   qui-web = stdenvNoCC.mkDerivation (finalAttrs': {
@@ -43,7 +43,7 @@ buildGo127Module (finalAttrs: {
         ;
       pnpm = pnpm_11;
       fetcherVersion = 4;
-      hash = "sha256-2gDYiO/tBJMAUR93jy8L9bG1IU8/Ebv4K+g6Gs7KT5k=";
+      hash = "sha256-ekxcX3caeaw3d6U7XyLnfiJCUbmVG/+4XDo0d4PMV7M=";
     };
 
     postBuild = ''
@@ -55,12 +55,14 @@ buildGo127Module (finalAttrs: {
     '';
   });
 
-  vendorHash = "sha256-j4KkQXCJFy+m9GG09CtPGIlBdHdsxhE/6Vn/vWr8ykQ=";
+  vendorHash = "sha256-06AKYsrCVOaiRNrwXxeaTAf2+cfBR7xBcurZzjfIhpo=";
 
   preBuild = ''
     cp -r ${finalAttrs.qui-web}/* web/dist
   '';
 
+  subPackages = [ "cmd/qui" ];
+
   ldflags = [
     "-X github.com/autobrr/qui/internal/buildinfo.Version=${finalAttrs.version}"
     "-X main.PolarOrgID="
