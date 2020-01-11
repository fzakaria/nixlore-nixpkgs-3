From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] clearsilver: python -> python2
Date: Sat, 11 Jan 2020 23:13:44 +0000
Message-ID: <77535.patch.2354fed5fe7c@nixpkgs.nixlore.dev>
In-Reply-To: <77535@nixpkgs.nixlore.dev>
References: <77535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77535/commits/2354fed5fe7ce8db61b23da281d02ef368ef51c8
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/clearsilver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/clearsilver/default.nix b/pkgs/development/libraries/clearsilver/default.nix
index fd4d8d5ca31b..de5fe2ff5727 100644
--- a/pkgs/development/libraries/clearsilver/default.nix
+++ b/pkgs/development/libraries/clearsilver/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, fetchpatch, python }:
+{ stdenv, fetchurl, fetchpatch, python2 }:
 
 stdenv.mkDerivation rec {
   name = "clearsilver-0.10.5";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   PYTHON_SITE = "$(out)/site-packages";
 
   configureFlags = [
-    "--with-python=${python}/bin/python"
+    "--with-python=${python2}/bin/python"
     "--disable-apache"
     "--disable-perl"
     "--disable-ruby"
