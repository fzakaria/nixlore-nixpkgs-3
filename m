From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxslt: remove optional cryptoSupport libgcrypt option
Date: Fri, 18 Dec 2026 15:51:11 +0000
Message-ID: <604264.patch.f2503a359af5@nixpkgs.nixlore.dev>
In-Reply-To: <604264@nixpkgs.nixlore.dev>
References: <604264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604264/commits/f2503a359af545dce0eddb2b0e86b7acb3118b7c
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxslt/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/li/libxslt/package.nix b/pkgs/by-name/li/libxslt/package.nix
index 484a74d9b8b9..fbd5b0a732ba 100644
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
@@ -123,9 +121,6 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2.py
     python3
     ncurses
-  ]
-  ++ lib.optionals cryptoSupport [
-    libgcrypt
   ];
 
   propagatedBuildInputs = [
@@ -134,7 +129,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     (lib.withFeature pythonSupport "python")
-    (lib.withFeature cryptoSupport "crypto")
   ]
   ++ lib.optionals pythonSupport [
     "PYTHON=${python3.pythonOnBuildForHost.interpreter}"
