From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tevent, samba4: use tevent 0.9.29 for samba4
Date: Wed, 28 Sep 2016 21:33:57 +0000
Message-ID: <19059.patch.d8d5c7f026f2@nixpkgs.nixlore.dev>
In-Reply-To: <19059@nixpkgs.nixlore.dev>
References: <19059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19059/commits/d8d5c7f026f2e23cfd0cb9ce6b1fbdcf876c64b3
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Samba 4 currently fails to run with tevent 0.9.30

See: https://www.spinics.net/lists/samba/msg136922.html
Closes #19013
---
 pkgs/development/libraries/tevent/0.9.29.nix | 33 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  6 ++++
 2 files changed, 39 insertions(+)
 create mode 100755 pkgs/development/libraries/tevent/0.9.29.nix
 mode change 100644 => 100755 pkgs/top-level/all-packages.nix

diff --git a/pkgs/development/libraries/tevent/0.9.29.nix b/pkgs/development/libraries/tevent/0.9.29.nix
new file mode 100755
index 000000000000..67a31eded695
--- /dev/null
+++ b/pkgs/development/libraries/tevent/0.9.29.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchurl, python, pkgconfig, readline, talloc
+, libxslt, docbook_xsl, docbook_xml_dtd_42
+}:
+
+stdenv.mkDerivation rec {
+  name = "tevent-0.9.29";
+
+  src = fetchurl {
+    url = "mirror://samba/tevent/${name}.tar.gz";
+    sha256 = "0ay4l6x7p3p33d9q1vy251gng6fiwhg03sdyflhzw65ppfq1kxd4";
+  };
+
+  buildInputs = [
+    python pkgconfig readline talloc libxslt docbook_xsl docbook_xml_dtd_42
+  ];
+
+  preConfigure = ''
+    sed -i 's,#!/usr/bin/env python,#!${python}/bin/python,g' buildtools/bin/waf
+  '';
+
+  configureFlags = [
+    "--bundled-libraries=NONE"
+    "--builtin-libraries=replace"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "An event system based on the talloc memory management library";
+    homepage = http://tevent.samba.org/;
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ wkennington ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
old mode 100644
new mode 100755
index 58eda14f3b83..89b392641e91
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9128,6 +9128,10 @@ in
     python = python2;
   };
 
+  tevent_0_9_29 = callPackage ../development/libraries/tevent/0.9.29.nix {
+    python = python2;
+  };
+
   tet = callPackage ../development/tools/misc/tet { };
 
   thrift = callPackage ../development/libraries/thrift {
@@ -10165,6 +10169,8 @@ in
 
   samba4 = callPackage ../servers/samba/4.x.nix {
     python = python2;
+    # Samba 4 crashes with tevent 0.9.30
+    tevent =  tevent_0_9_29;
     # enableLDAP
   };
 
