From: "Jascha Geerds" <jg@ekby.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] ldns: Add linux to platforms
Date: Wed, 08 Jul 2015 16:15:48 +0000
Message-ID: <8708.patch.8c6a2e3b5d29@nixpkgs.nixlore.dev>
In-Reply-To: <8708@nixpkgs.nixlore.dev>
References: <8708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8708/commits/8c6a2e3b5d291bfc08bb62a50772431e3a5f1854
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ldns/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ldns/default.nix b/pkgs/development/libraries/ldns/default.nix
index 01aeeecc6f6e..2b153036f90d 100644
--- a/pkgs/development/libraries/ldns/default.nix
+++ b/pkgs/development/libraries/ldns/default.nix
@@ -16,9 +16,10 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--with-ssl=${openssl}" "--with-drill" ];
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Library with the aim of simplifying DNS programming in C";
-    license = stdenv.lib.licenses.bsd3;
+    license = licenses.bsd3;
     homepage = "http://www.nlnetlabs.nl/projects/ldns/";
+    platforms = platforms.linux;
   };
 }
