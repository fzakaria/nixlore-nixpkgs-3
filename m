From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxslt: remove optional cryptoSupport libgcrypt option
Date: Fri, 18 Dec 2026 15:51:11 +0000
Message-ID: <604264.patch.751bf44996c2@nixpkgs.nixlore.dev>
In-Reply-To: <604264@nixpkgs.nixlore.dev>
References: <604264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604264/commits/751bf44996c2e4ce7f0d849db0d35b8fcb4b370f
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxslt/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/li/libxslt/package.nix b/pkgs/by-name/li/libxslt/package.nix
index 4e6561d0c271..5e2dae022e7a 100644
--- a/pkgs/by-name/li/libxslt/package.nix
+++ b/pkgs/by-name/li/libxslt/package.nix
@@ -10,8 +10,6 @@
   gettext,
   python3,
   ncurses,
-  libgcrypt,
-  cryptoSupport ? false,
   pythonSupport ? libxml2.pythonSupport,
   gnome,
 }:
@@ -85,9 +83,6 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2.py
     python3
     ncurses
-  ]
-  ++ lib.optionals cryptoSupport [
-    libgcrypt
   ];
 
   propagatedBuildInputs = [
@@ -97,7 +92,6 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     (lib.withFeature pythonSupport "python")
     (lib.optionalString pythonSupport "PYTHON=${python3.pythonOnBuildForHost.interpreter}")
-    (lib.withFeature cryptoSupport "crypto")
   ];
 
   enableParallelBuilding = true;
