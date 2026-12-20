From: "DarkOnion0" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appflowy: 0.15.1 -> 0.16.0
Date: Sun, 20 Dec 2026 13:26:11 +0000
Message-ID: <605063.patch.e7f352d63a2e@nixpkgs.nixlore.dev>
In-Reply-To: <605063@nixpkgs.nixlore.dev>
References: <605063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605063/commits/e7f352d63a2ef1cde8b0428d3dbc6e63a5f6131b
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/appflowy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/appflowy/package.nix b/pkgs/by-name/ap/appflowy/package.nix
index e51d6f36e041..6d5ca2d725ae 100644
--- a/pkgs/by-name/ap/appflowy/package.nix
+++ b/pkgs/by-name/ap/appflowy/package.nix
@@ -22,11 +22,11 @@ let
     {
       x86_64-linux = {
         urlSuffix = "linux-x86_64.tar.gz";
-        hash = "sha256-SLGfDKr+dmRIxU+iguJComdfaPuwoIOQlkXf7v17p8I=";
+        hash = "sha256-U1aLJWxP/chx9euXWPNBD1xYb3p344MBzFGQ1+g0Ipg=";
       };
       aarch64-darwin = {
         urlSuffix = "macos-universal.zip";
-        hash = "sha256-R6pSJLcWW4ieEjQq4y/NufE4IroIX3iCNXgxNXg2Rzk=";
+        hash = "sha256-oLKQKslUens84DegAVnI21WN+gALkw5mCL2mP6TBn5o=";
       };
     }
     ."${stdenvNoCC.hostPlatform.system}"
@@ -34,7 +34,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "appflowy";
-  version = "0.15.1";
+  version = "0.16.0";
 
   src = fetchzip {
     url = "https://github.com/AppFlowy-IO/appflowy/releases/download/${finalAttrs.version}/AppFlowy-${finalAttrs.version}-${dist.urlSuffix}";
