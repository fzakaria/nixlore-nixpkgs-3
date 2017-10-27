From: "adisbladis" <adis@blad.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dpkg: 1.18.24 -> 1.19.0.4
Date: Fri, 27 Oct 2017 04:26:11 +0000
Message-ID: <30854.patch.7f037f17a7f0@nixpkgs.nixlore.dev>
In-Reply-To: <30854@nixpkgs.nixlore.dev>
References: <30854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30854/commits/7f037f17a7f0f6d585b87abb50cf1ac7978e01df
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/package-management/dpkg/default.nix | 24 ++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/dpkg/default.nix b/pkgs/tools/package-management/dpkg/default.nix
index 53c39003483d..e97d21266b29 100644
--- a/pkgs/tools/package-management/dpkg/default.nix
+++ b/pkgs/tools/package-management/dpkg/default.nix
@@ -1,12 +1,12 @@
-{ stdenv, fetchurl, perl, zlib, bzip2, xz, makeWrapper }:
+{ stdenv, fetchurl, perl, zlib, bzip2, xz, makeWrapper, coreutils }:
 
 stdenv.mkDerivation rec {
   name = "dpkg-${version}";
-  version = "1.18.24";
+  version = "1.19.0.4";
 
   src = fetchurl {
     url = "mirror://debian/pool/main/d/dpkg/dpkg_${version}.tar.xz";
-    sha256 = "1d6p22vk1b9v16q96mwaz9w2xr4ly28yamkh49md9gq67qfhhlyq";
+    sha256 = "02lrwrkl2g1jwj71088rwswx07a1zq1jkq7193lbvy8jj2qnp9lq";
   };
 
   configureFlags = [
@@ -31,6 +31,24 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  patchPhase = ''
+    patchShebangs .
+
+    # Dpkg commands sometimes calls out to shell commands
+    substituteInPlace lib/dpkg/dpkg.h --replace '"dpkg-deb"' \"$out/bin/dpkg-deb\"
+    substituteInPlace lib/dpkg/dpkg.h --replace '"dpkg-split"' \"$out/bin/dpkg-split\"
+    substituteInPlace lib/dpkg/dpkg.h --replace '"dpkg-query"' \"$out/bin/dpkg-query\"
+    substituteInPlace lib/dpkg/dpkg.h --replace '"dpkg-divert"' \"$out/bin/dpkg-divert\"
+    substituteInPlace lib/dpkg/dpkg.h --replace '"dpkg-statoverride"' \"$out/bin/dpkg-statoverride\"
+    substituteInPlace lib/dpkg/dpkg.h --replace '"dpkg-trigger"' \"$out/bin/dpkg-trigger\"
+    substituteInPlace lib/dpkg/dpkg.h --replace '"dpkg"' \"$out/bin/dpkg\"
+    substituteInPlace lib/dpkg/dpkg.h --replace '"debsig-verify"' \"$out/bin/debsig-verify\"
+
+    substituteInPlace lib/dpkg/dpkg.h --replace '"rm"' \"${coreutils}/bin/rm\"
+    substituteInPlace lib/dpkg/dpkg.h --replace '"cat"' \"${coreutils}/bin/cat\"
+    substituteInPlace lib/dpkg/dpkg.h --replace '"diff"' \"${coreutils}/bin/diff\"
+  '';
+
   buildInputs = [ perl zlib bzip2 xz ];
   nativeBuildInputs = [ makeWrapper ];
 
