From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsyncd: 2.1.5 -> 2.1.6
Date: Sun, 20 Dec 2015 21:11:49 +0000
Message-ID: <11849.patch.760ec896ae5b@nixpkgs.nixlore.dev>
In-Reply-To: <11849@nixpkgs.nixlore.dev>
References: <11849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11849/commits/760ec896ae5b90a22c21523605e37228f1665c2f
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/sync/lsyncd/default.nix        | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/sync/lsyncd/default.nix b/pkgs/applications/networking/sync/lsyncd/default.nix
index 775da905ea91..b190b05e2891 100644
--- a/pkgs/applications/networking/sync/lsyncd/default.nix
+++ b/pkgs/applications/networking/sync/lsyncd/default.nix
@@ -1,32 +1,27 @@
-{ stdenv, fetchFromGitHub, automake, autoconf, lua, pkgconfig, rsync,
+{ stdenv, fetchFromGitHub, cmake, lua, pkgconfig, rsync,
   asciidoc, libxml2, docbook_xml_dtd_45, docbook_xml_xslt, libxslt }:
 
 stdenv.mkDerivation rec {
   name = "lsyncd-${version}";
-  version = "2.1.5";
+  version = "2.1.6";
 
   src = fetchFromGitHub {
     owner = "axkibe";
     repo = "lsyncd";
     rev = "release-${version}";
-    sha256 = "0jvr2rv34jyjrv7188vdv1z8vgvm4wydqwsp9x5ksfzh9drbq5gn";
+    sha256 = "1cab96h4qfyapk7lb682j1d8k0hpv7h9pl41vdgc0vr4bq4c3ij2";
   };
 
-  patches = [ ./configure-a2x-fix.patch ];
-
-  preConfigurePhase = ''
+  patchPhase = ''
     substituteInPlace default-rsync.lua \
-      --replace "binary        = '/usr/bin/rsync'," "binary        = '${rsync}/bin/rsync',"
+      --replace "/usr/bin/rsync" "${rsync}/bin/rsync"
   '';
 
-  configurePhase = ''
-    ./autogen.sh --prefix=$out
-    ./configure --prefix=$out
-  '';
+  dontUseCmakeBuildDir = true;
 
   buildInputs = [
     rsync
-    automake autoconf lua pkgconfig
+    cmake lua pkgconfig
     asciidoc libxml2 docbook_xml_dtd_45 docbook_xml_xslt libxslt
   ];
 
