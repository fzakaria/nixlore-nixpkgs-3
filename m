From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] pacemaker: add pkgConfigModules and test
Date: Mon, 28 Dec 2026 00:54:46 +0000
Message-ID: <608285.patch.3ad8d989a808@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/3ad8d989a808df15bd75833d10a7ef2909626055
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pacemaker/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pa/pacemaker/package.nix b/pkgs/by-name/pa/pacemaker/package.nix
index 86ed29f4ea3b..cdf3251a85e8 100644
--- a/pkgs/by-name/pa/pacemaker/package.nix
+++ b/pkgs/by-name/pa/pacemaker/package.nix
@@ -23,6 +23,7 @@
   pkg-config,
   python3,
   nixosTests,
+  testers,
   versionCheckHook,
 
   # Pacemaker is compiled twice, once with forOCF = true to extract its
@@ -136,6 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     inherit (nixosTests) pacemaker;
+    pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
   };
 
   __structuredAttrs = true;
@@ -149,5 +151,6 @@ stdenv.mkDerivation (finalAttrs: {
       ryantm
       astro
     ];
+    pkgConfigModules = [ "pacemaker-schemas" ];
   };
 })
