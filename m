From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-edge: 159.0.4402.55 -> 159.0.4402.72
Date: Thu, 24 Dec 2026 08:36:10 +0000
Message-ID: <606819.patch.8defb0e0bbe9@nixpkgs.nixlore.dev>
In-Reply-To: <606819@nixpkgs.nixlore.dev>
References: <606819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606819/commits/8defb0e0bbe9ecbdc0b09687c147e429327456e5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 80350d47a40c1dbee2b39c470ed8246106f8f1da)
---
 pkgs/by-name/mi/microsoft-edge/package.nix | 10 +++++-----
 pkgs/by-name/ms/msedgedriver/package.nix   |  8 ++++----
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 245a1ed8045f..5015524d161a 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -186,11 +186,11 @@ let
 
   linux = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "159.0.4402.55";
+    version = "159.0.4402.72";
 
     src = fetchurl {
       url = "https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-stable/microsoft-edge-stable_${finalAttrs.version}-1_amd64.deb";
-      hash = "sha256-h5XOYLgSW12cjYqaLodVP5/ukj3oIx/y6sui9CPyFLs=";
+      hash = "sha256-HLb/Q9a7nLOINTobyQWgTHWLyyKoKq5ufxzvXtjhWeo=";
     };
 
     # With strictDeps on, some shebangs were not being patched correctly
@@ -296,12 +296,12 @@ let
 
   darwin = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "159.0.4402.55";
-    uuid = "fbca0922-9e63-4dc1-8060-76d4e588a8ff";
+    version = "159.0.4402.72";
+    uuid = "4a9e0f88-49ce-4355-8c11-c6c0d56cc807";
 
     src = fetchurl {
       url = "https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/${finalAttrs.uuid}/MicrosoftEdge-${finalAttrs.version}.dmg";
-      hash = "sha256-1O8bO0K5/Col6YaLMoh7Ccf8PAnW8lt3HOfqEvNCtDo=";
+      hash = "sha256-k9CuhYb0b1CkOUAwOk0/WjNagkjjVcTXcaMLFskvFJw=";
     };
 
     dontPatch = true;
diff --git a/pkgs/by-name/ms/msedgedriver/package.nix b/pkgs/by-name/ms/msedgedriver/package.nix
index b37ef8e9dfaa..cd99c4ac6e48 100644
--- a/pkgs/by-name/ms/msedgedriver/package.nix
+++ b/pkgs/by-name/ms/msedgedriver/package.nix
@@ -12,7 +12,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "msedgedriver";
-  version = "159.0.4402.55";
+  version = "159.0.4402.72";
 
   src =
     let
@@ -28,9 +28,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       url = "https://msedgedriver.microsoft.com/${finalAttrs.version}/edgedriver_${driverArch}.zip";
       hash =
         {
-          mac64_m1 = "sha256-iNeNxWsq5XuJzQJ5zQUcbMpH/d7KKTVXChanu5oSZEQ=";
-          mac64 = "sha256-B0ol3RCXpcidq7fbgiWQGW0SzI/0I+4J5zzL7Lo+DlM=";
-          linux64 = "sha256-8rd/cOBjDCJZEx7iLWMN3mWwhyfYCb8fF9gk80cpheA=";
+          mac64_m1 = "sha256-VAlA/z95d5GoIfU5YBtmDLNmRn61/kQy9kJmBE4wiIg=";
+          mac64 = "sha256-FK6XdLA7n5Zs8qbulMEUbvbv7ri4yHjVTuexKIveRkk=";
+          linux64 = "sha256-NeikOPm9G35CkHDY3Y3J+tPNzvr6nJkOrPI96EHevrg=";
         }
         .${driverArch};
       stripRoot = false;
