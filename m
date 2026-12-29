From: "david" <dafitt@posteo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photofield: 0.18.0 -> 0.25.2
Date: Tue, 29 Dec 2026 21:12:56 +0000
Message-ID: <609124.patch.ee8f394a868e@nixpkgs.nixlore.dev>
In-Reply-To: <609124@nixpkgs.nixlore.dev>
References: <609124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609124/commits/ee8f394a868eca502f8125e9393076418d736c41
X-GitHub-Login: dafitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photofield/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ph/photofield/package.nix b/pkgs/by-name/ph/photofield/package.nix
index 7bd7483d4e83..821b81f7fe6a 100644
--- a/pkgs/by-name/ph/photofield/package.nix
+++ b/pkgs/by-name/ph/photofield/package.nix
@@ -12,13 +12,13 @@
 }:
 
 let
-  version = "0.18.0";
+  version = "0.25.2";
 
   src = fetchFromGitHub {
     owner = "SmilyOrg";
     repo = "photofield";
     tag = "v${version}";
-    hash = "sha256-ZPEkvh+wVudDz7h+5V8I90myyi4ksTU5B5ffI7DrCL0=";
+    hash = "sha256-4Quj7dFrLq6Bb/8Qh6c0gNIR7U2U08WiafmRSAbzxOI=";
   };
 
   webui = buildNpmPackage {
@@ -27,7 +27,7 @@ let
 
     sourceRoot = "${src.name}/ui";
 
-    npmDepsHash = "sha256-ULl4wHEo/PP0Y0O5po7eRDd+T/UjkZhQGIj262WFtFU=";
+    npmDepsHash = "sha256-Bb6cMfqclHfdIjxF31wtR+0RRoohjEPxGSvZNfOexTI=";
 
     installPhase = ''
       mkdir -p $out/share
@@ -40,7 +40,7 @@ buildGoModule {
   pname = "photofield";
   inherit version src;
 
-  vendorHash = "sha256-m0RJgwDO+IcMCbtq2WZixMzZWtglHM6wpoPKOEU0CCw=";
+  vendorHash = "sha256-jFXsFv1NU2YpTEPAW7X8cN4Q/HXWBSkN6dQacgVDe5I=";
 
   preBuild = ''
     cp -r ${webui}/share/photofield-ui ui/dist
@@ -70,7 +70,10 @@ buildGoModule {
   '';
 
   passthru = {
-    updateScript = nix-update-script { };
+    inherit webui;
+    updateScript = nix-update-script {
+      extraArgs = [ "--subpackage=webui" ];
+    };
     tests.version = testers.testVersion {
       package = photofield;
       command = "photofield -version";
