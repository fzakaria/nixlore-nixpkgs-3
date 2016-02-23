From: "Bruno Bzeznik Bruno.Bzeznik@imag.fr" <Bruno.Bzeznik@imag.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdap: fixed pkg name (version missing)
Date: Tue, 23 Feb 2016 14:20:54 +0000
Message-ID: <13390.patch.a60df02d02bf@nixpkgs.nixlore.dev>
In-Reply-To: <13390@nixpkgs.nixlore.dev>
References: <13390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13390/commits/a60df02d02bf77ee88d4124885f763d3eeb142d1
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libdap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libdap/default.nix b/pkgs/development/libraries/libdap/default.nix
index adb57f1ee778..2e76c510bdda 100644
--- a/pkgs/development/libraries/libdap/default.nix
+++ b/pkgs/development/libraries/libdap/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   version = "3.15.1";
-  name = "libdap";
+  name = "libdap-${version}";
 
   buildInputs = [ bison libuuid curl libxml2 flex ];
 
   src = fetchurl {
-    url = "http://www.opendap.org/pub/source/${name}-${version}.tar.gz";
+    url = "http://www.opendap.org/pub/source/${name}.tar.gz";
     sha256 = "6ee13cc69ae0b5e7552ddfd17013ebb385859bba66f42a2cfba3b3be7aa4ef0f";
   };
 
