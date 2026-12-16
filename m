From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libraqm: enable strictDeps, enable structuredAttrs, modernize
Date: Wed, 16 Dec 2026 10:40:37 +0000
Message-ID: <603147.patch.7ef67eb48ff9@nixpkgs.nixlore.dev>
In-Reply-To: <603147@nixpkgs.nixlore.dev>
References: <603147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603147/commits/7ef67eb48ff9e3713fad0be7234426fbc230678b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libraqm/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libraqm/package.nix b/pkgs/by-name/li/libraqm/package.nix
index e2236249055e..7ab3d352f5a2 100644
--- a/pkgs/by-name/li/libraqm/package.nix
+++ b/pkgs/by-name/li/libraqm/package.nix
@@ -8,6 +8,7 @@
   freetype,
   harfbuzz,
   fribidi,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,8 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "HOST-Oman";
     repo = "libraqm";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-3wE2Xr07kFMDw5j6cWwv1cutL2bg7Ia7CdkAx4ysa5A=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3wE2Xr07kFMDw5j6cWwv1cutL2bg7Ia7CdkAx4ysa5A=";
   };
 
   buildInputs = [
@@ -33,13 +34,20 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
   ];
 
+  strictDeps = true;
+
   doCheck = true;
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     description = "Library for complex text layout";
     homepage = "https://github.com/HOST-Oman/libraqm";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sifmelcara ];
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "raqm" ];
   };
 })
