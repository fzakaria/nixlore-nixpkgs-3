From: "Emil Rangden" <emil.rangden@chas.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix crackxls libgsf dependency
Date: Tue, 02 Jun 2015 12:30:06 +0000
Message-ID: <8128.patch.6eb4fdeb4d87@nixpkgs.nixlore.dev>
In-Reply-To: <8128@nixpkgs.nixlore.dev>
References: <8128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8128/commits/6eb4fdeb4d87847f7196115043ffd11dd7ee2985
X-GitHub-Login: monocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/crackxls/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/crackxls/default.nix b/pkgs/tools/security/crackxls/default.nix
index c593650dbd45..37e3e048a767 100644
--- a/pkgs/tools/security/crackxls/default.nix
+++ b/pkgs/tools/security/crackxls/default.nix
@@ -1,17 +1,17 @@
-{ stdenv, fetchgit, autoconf, automake, openssl, libgsf }:
+{ stdenv, fetchgit, pkgconfig, autoconf, automake, openssl, libgsf, gmp }:
 
 stdenv.mkDerivation rec {
 
   name = "crackxls-${version}";
-  version = "v0.4";
+  version = "0.4";
 
   src = fetchgit {
     url = https://github.com/GavinSmith0123/crackxls2003.git;
-    rev = "refs/tags/${version}";
+    rev = "refs/tags/v${version}";
     sha256 = "0q5jl7hcds3f0rhly3iy4fhhbyh9cdrfaw7zdrazzf1wswwhyssz";
   };
 
-  buildInputs = [ openssl libgsf automake autoconf ];
+  buildInputs = [ pkgconfig autoconf automake openssl libgsf gmp ];
 
   installPhase =
   ''
