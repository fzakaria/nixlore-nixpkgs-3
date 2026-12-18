From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srecord: remove optional libgcrypt option
Date: Fri, 18 Dec 2026 16:02:57 +0000
Message-ID: <604268.patch.da56d59540b0@nixpkgs.nixlore.dev>
In-Reply-To: <604268@nixpkgs.nixlore.dev>
References: <604268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604268/commits/da56d59540b073c53bd5e1bf63dc9d7228b390b1
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is done to improve the security and pqc posture in nixpkgs by reducing the amount of different crypto libraries
---
 pkgs/by-name/sr/srecord/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sr/srecord/package.nix b/pkgs/by-name/sr/srecord/package.nix
index 0fdb192f0751..06ef6e575866 100644
--- a/pkgs/by-name/sr/srecord/package.nix
+++ b/pkgs/by-name/sr/srecord/package.nix
@@ -6,7 +6,6 @@
   libtool,
   groff,
   ghostscript,
-  libgcrypt ? null,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -27,12 +26,11 @@ stdenv.mkDerivation (finalAttrs: {
     ghostscript # ps2pdf
   ];
 
-  buildInputs = [
-    boost
-    libgcrypt
-  ];
+  buildInputs = [ boost ];
 
-  configureFlags = lib.optional (libgcrypt == null) "--without-gcrypt";
+  configureFlags = [
+    "--without-gcrypt"
+  ];
 
   meta = {
     description = "Collection of powerful tools for manipulating EPROM load files";
