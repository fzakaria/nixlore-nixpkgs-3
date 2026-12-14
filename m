From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libnxml: set passthru.tests.pkg-config
Date: Mon, 14 Dec 2026 23:02:24 +0000
Message-ID: <602543.patch.dd34bc4d8799@nixpkgs.nixlore.dev>
In-Reply-To: <602543@nixpkgs.nixlore.dev>
References: <602543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602543/commits/dd34bc4d8799a46ec6985773fa37cc866d20f6c2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnxml/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libnxml/package.nix b/pkgs/by-name/li/libnxml/package.nix
index efc7f9782d72..85149bace9a4 100644
--- a/pkgs/by-name/li/libnxml/package.nix
+++ b/pkgs/by-name/li/libnxml/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   curl,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,11 +24,17 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ curl ];
 
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    versionCheck = true;
+  };
+
   meta = {
     homepage = "https://github.com/bakulf/libnxml";
     description = "C library for parsing, writing and creating XML 1.0 and 1.1 files or streams";
     license = lib.licenses.lgpl2;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ sigmanificient ];
+    pkgConfigModules = [ "nxml" ];
   };
 })
