From: "codyopel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sassc: 3.1.0 -> 3.2.1
Date: Thu, 07 May 2015 13:53:40 +0000
Message-ID: <7748.patch.0f4b78742866@nixpkgs.nixlore.dev>
In-Reply-To: <7748@nixpkgs.nixlore.dev>
References: <7748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7748/commits/0f4b787428668c0f23f97abb635939de9a3b5642
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/sassc/default.nix | 28 ++++++++++--------------
 1 file changed, 11 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/tools/sassc/default.nix b/pkgs/development/tools/sassc/default.nix
index b9b897421658..451ee3a719cf 100644
--- a/pkgs/development/tools/sassc/default.nix
+++ b/pkgs/development/tools/sassc/default.nix
@@ -1,32 +1,26 @@
-{ stdenv, fetchFromGitHub, autoconf, automake, libtool, libsass }:
+{ stdenv, fetchurl, autoreconfHook, libsass }:
 
 stdenv.mkDerivation rec {
-  name = "sassc";
-  version = "3.1.0";
+  name = "sassc-${version}";
+  version = "3.2.1";
 
-  src = fetchFromGitHub {
-    owner = "sass";
-    repo = "sassc";
-    rev = version;
-    sha256 = "0lpilmsir9b9292a4b8kq3zzg5cfh031p0krgam5rmsn39i6ivs4";
+  src = fetchurl {
+    url = "https://github.com/sass/sassc/archive/${version}.tar.gz";
+    sha256 = "18pp7ylcwfvfagvnpw660cdvv7cjl7pl9v8x7xr05fp2l6133rxw";
   };
 
-  preConfigure = ''
-    export SASSC_VERSION="3.1.0"
-    autoreconf --force --install
+  patchPhase = ''
+    export SASSC_VERSION=${version}
   '';
 
-  buildInputs = [ autoconf automake libtool libsass ];
+  nativeBuildInputs = [ autoreconfHook ];
 
-  installPhase = ''
-    mkdir -p $out/bin
-    cp sassc $out/bin/
-  '';
+  buildInputs = [ libsass ];
 
   meta = with stdenv.lib; {
     description = "A front-end for libsass";
-    license = licenses.mit;
     homepage = https://github.com/sass/sassc/;
+    license = licenses.mit;
     maintainers = with maintainers; [ pjones ];
     platforms = platforms.unix;
   };
