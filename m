From: =?utf-8?q?St=C3=A9phane_Jourdois?= <sjourdois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cracklib: 2.9.4 -> 2.9.6
Date: Wed, 11 Nov 2015 12:42:12 +0000
Message-ID: <10967.patch.50783998a21d@nixpkgs.nixlore.dev>
In-Reply-To: <10967@nixpkgs.nixlore.dev>
References: <10967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10967/commits/50783998a21de80c238e009016ff46f963a14a24
X-GitHub-Login: sjourdois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cracklib/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/cracklib/default.nix b/pkgs/development/libraries/cracklib/default.nix
index e394c9db4ce3..d316b5bf2d1e 100644
--- a/pkgs/development/libraries/cracklib/default.nix
+++ b/pkgs/development/libraries/cracklib/default.nix
@@ -1,17 +1,17 @@
 { stdenv, fetchurl, libintlOrEmpty, zlib, gettext }:
 
 stdenv.mkDerivation rec {
-  name = "cracklib-2.9.4";
+  name = "cracklib-2.9.6";
 
   src = fetchurl {
-    url = "mirror://sourceforge/cracklib/${name}.tar.gz";
-    sha256 = "0n49prh5rffl33bxy8qf46cqm6mswdlqpmm6iqi490w0p6s6da7j";
+    url = "https://github.com/cracklib/cracklib/releases/download/${name}/${name}.tar.gz";
+    sha256 = "0hrkb0prf7n92w6rxgq0ilzkk6rkhpys2cfqkrbzswp27na7dkqp";
   };
 
   buildInputs = [ libintlOrEmpty zlib gettext ];
 
   meta = with stdenv.lib; {
-    homepage    = http://sourceforge.net/projects/cracklib;
+    homepage    = https://github.com/cracklib/cracklib;
     description = "A library for checking the strength of passwords";
     maintainers = with maintainers; [ lovek323 ];
     platforms   = platforms.unix;
