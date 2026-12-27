From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] libtatsu: enable strictDeps, structuredAttrs, add pkgConfigModules/testMetaPkgConfig
Date: Sun, 27 Dec 2026 00:45:13 +0000
Message-ID: <607833.patch.89d44533dab2@nixpkgs.nixlore.dev>
In-Reply-To: <607833@nixpkgs.nixlore.dev>
References: <607833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607833/commits/89d44533dab2e06915e24f29babac1cc36c96866
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtatsu/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libtatsu/package.nix b/pkgs/by-name/li/libtatsu/package.nix
index d296a5e457e3..9699f99e345e 100644
--- a/pkgs/by-name/li/libtatsu/package.nix
+++ b/pkgs/by-name/li/libtatsu/package.nix
@@ -7,12 +7,16 @@
   libplist,
   libimobiledevice-glue,
   curl,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtatsu";
   version = "1.1.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "libimobiledevice";
     repo = "libtatsu";
@@ -36,11 +40,14 @@ stdenv.mkDerivation (finalAttrs: {
     curl
   ];
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Library handling the communication with Apple's Tatsu Signing Server (TSS)";
     homepage = "https://github.com/libimobiledevice/libtatsu";
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ nxm ];
+    pkgConfigModules = [ "libtatsu-1.0" ];
   };
 })
