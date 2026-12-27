From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] libimobiledevice-glue: enable strictDeps, structuredAttrs, modernize
Date: Sun, 27 Dec 2026 00:45:15 +0000
Message-ID: <607833.patch.4732374374cf@nixpkgs.nixlore.dev>
In-Reply-To: <607833@nixpkgs.nixlore.dev>
References: <607833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607833/commits/4732374374cf923d20171563baa0da87fa3e94ac
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libimobiledevice-glue/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libimobiledevice-glue/package.nix b/pkgs/by-name/li/libimobiledevice-glue/package.nix
index 10a1991d7bf4..24ebb251f1fb 100644
--- a/pkgs/by-name/li/libimobiledevice-glue/package.nix
+++ b/pkgs/by-name/li/libimobiledevice-glue/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   libplist,
   nix-update-script,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -15,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "libimobiledevice";
     repo = "libimobiledevice-glue";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-3MEATpgk8OlRvPJRFcfJxkVAtB1Nszokp9u68/SME6c=";
   };
 
@@ -32,12 +33,19 @@ stdenv.mkDerivation (finalAttrs: {
     libplist
   ];
 
+  strictDeps = true;
+
   outputs = [
     "out"
     "dev"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
+  __structuredAttrs = true;
 
   meta = {
     homepage = "https://github.com/libimobiledevice/libimobiledevice-glue";
@@ -45,5 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.unix;
     maintainers = [ ];
+    pkgConfigModules = [ "libimobiledevice-glue-1.0" ];
   };
 })
