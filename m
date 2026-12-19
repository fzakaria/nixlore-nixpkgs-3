From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] namecoind: fix crash and add version check
Date: Sat, 19 Dec 2026 23:28:03 +0000
Message-ID: <604850.patch.4420767edb0d@nixpkgs.nixlore.dev>
In-Reply-To: <604850@nixpkgs.nixlore.dev>
References: <604850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604850/commits/4420767edb0d2c84aad9d918f1557001e5cce68a
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/namecoind/package.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/by-name/na/namecoind/package.nix b/pkgs/by-name/na/namecoind/package.nix
index 3814b7bdd128..1f973eaeebfd 100644
--- a/pkgs/by-name/na/namecoind/package.nix
+++ b/pkgs/by-name/na/namecoind/package.nix
@@ -2,6 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
+  testers,
   python3,
   boost,
   libevent,
@@ -31,6 +33,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ty0TTWhzYGfsRk+DAB4+3GsHjvCblzqrW/6pc+8cnls=";
   };
 
+  patches = [
+    # Fix immediate segfault with gcc ≥ 16
+    (fetchpatch {
+      url = "https://github.com/namecoin/namecoin-core/commit/f5f6f326.patch";
+      hash = "sha256-7ercu5Kprontg2NsUH3O63CKT5Cdqeq3xpHNoPPYJho=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     cmake
@@ -70,6 +80,19 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
   checkFlags = [ "LC_ALL=en_US.UTF-8" ];
 
+  passthru.tests = {
+    namecoin-cli = testers.testVersion {
+      command = "namecoin-cli -version";
+      package = finalAttrs.finalPackage;
+      version = "v${finalAttrs.version}";
+    };
+    namecoind = testers.testVersion {
+      command = "env HOME=$PWD namecoind -version";
+      package = finalAttrs.finalPackage;
+      version = "v${finalAttrs.version}";
+    };
+  };
+
   meta = {
     description = "Decentralized open source information registration and transfer system based on the Bitcoin cryptocurrency";
     homepage = "https://namecoin.org";
