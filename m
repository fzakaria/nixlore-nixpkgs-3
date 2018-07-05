From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] qdigidoc: fetch TSL info
Date: Thu, 05 Jul 2018 12:43:22 +0000
Message-ID: <43068.patch.4b61b7814ee0@nixpkgs.nixlore.dev>
In-Reply-To: <43068@nixpkgs.nixlore.dev>
References: <43068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43068/commits/4b61b7814ee099bda460262aeb18a6f15d3b4048
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/qdigidoc/default.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/qdigidoc/default.nix b/pkgs/tools/security/qdigidoc/default.nix
index c4b35ed6c527..398f88ccfb6b 100644
--- a/pkgs/tools/security/qdigidoc/default.nix
+++ b/pkgs/tools/security/qdigidoc/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchgit, cmake, gettext, makeWrapper, pkgconfig, libdigidocpp
-, opensc, openldap, openssl, pcsclite, qtbase, qttranslations }:
+{ stdenv, fetchgit, fetchurl, cmake, darkhttpd, gettext, makeWrapper, pkgconfig
+, libdigidocpp, opensc, openldap, openssl, pcsclite, qtbase, qttranslations }:
 
 stdenv.mkDerivation rec {
   name = "qdigidoc-${version}";
@@ -12,13 +12,23 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  tsl = fetchurl {
+    url = "https://ec.europa.eu/information_society/policy/esignature/trusted-list/tl-mp.xml";
+    sha256 = "0llr2fj8vd097hcr1d0xmzdy4jydv0b5j5qlksbjffs22rqgal14";
+  };
+
+  nativeBuildInputs = [ cmake darkhttpd gettext makeWrapper pkgconfig ];
+
+  postPatch = ''
+    substituteInPlace client/CMakeLists.txt \
+      --replace $\{TSL_URL} file://${tsl}
+  '';
+
   patches = [
     # https://github.com/open-eid/qdigidoc/pull/163
     ./qt511.patch
   ];
 
-  nativeBuildInputs = [ cmake gettext makeWrapper pkgconfig ];
-
   buildInputs = [
     libdigidocpp
     opensc
