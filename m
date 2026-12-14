From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libsv: set passthru.tests.pkg-config
Date: Mon, 14 Dec 2026 23:34:58 +0000
Message-ID: <602565.patch.c68258c6ee6e@nixpkgs.nixlore.dev>
In-Reply-To: <602565@nixpkgs.nixlore.dev>
References: <602565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602565/commits/c68258c6ee6ea2c7f9a97c8574af1e6bd0600582
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214233458.AX4045uLCBkwT5C6U16QFf9ZPybAMgm3M-X63cp_E_w@z>

---
 pkgs/by-name/li/libsv/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libsv/package.nix b/pkgs/by-name/li/libsv/package.nix
index 30b0ec98c1a2..7b9c53c91038 100644
--- a/pkgs/by-name/li/libsv/package.nix
+++ b/pkgs/by-name/li/libsv/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -18,11 +19,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    versionCheck = true;
+  };
+
   meta = {
     description = "Public domain cross-platform semantic versioning in C99";
     homepage = "https://github.com/uael/sv";
     license = lib.licenses.unlicense;
     maintainers = [ lib.maintainers.sigmanificient ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "libsv" ];
   };
 })
