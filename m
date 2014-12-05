From: "bbarker" <beb82@cornell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] updated dmtcp major versions
Date: Fri, 05 Dec 2014 05:01:27 +0000
Message-ID: <5229.patch.1aa7fdf5c35b@nixpkgs.nixlore.dev>
In-Reply-To: <5229@nixpkgs.nixlore.dev>
References: <5229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5229/commits/1aa7fdf5c35bb45aba2b5f876a90aaf2225002ff
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/dmtcp/1.2.0.nix   | 41 ++++++++++++++++++++++++
 pkgs/os-specific/linux/dmtcp/default.nix | 12 ++++---
 2 files changed, 48 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/os-specific/linux/dmtcp/1.2.0.nix

diff --git a/pkgs/os-specific/linux/dmtcp/1.2.0.nix b/pkgs/os-specific/linux/dmtcp/1.2.0.nix
new file mode 100644
index 000000000000..c863be14461c
--- /dev/null
+++ b/pkgs/os-specific/linux/dmtcp/1.2.0.nix
@@ -0,0 +1,41 @@
+{stdenv, fetchurl, perl, python}:
+# Perl and Python required by the test suite.
+
+stdenv.mkDerivation rec {
+  name = "dmtcp-${version}";
+
+  version = "1.2.0";
+
+  buildInputs = [ perl python ];
+
+  src = fetchurl {
+    url = "mirror://sourceforge/dmtcp/dmtcp_${version}.tar.gz";
+    sha256 = "1pw3m4l1xf887xagd0yrrnb35s372j0kvjziyy3gmx9fxpga1jzb";
+  };
+
+  preConfigure = ''
+    substituteInPlace dmtcp/src/dmtcp_coordinator.cpp \
+      --replace /bin/bash /bin/sh
+    substituteInPlace utils/gdb-add-symbol-file \
+      --replace /bin/bash /bin/sh
+    substituteInPlace test/autotest.py \
+      --replace /usr/bin/env $(type -p env) \
+      --replace /bin/bash $(type -p bash) \
+      --replace /usr/bin/perl $(type -p perl) \
+      --replace /usr/bin/python $(type -p python)
+  '';
+
+  doCheck = true;
+
+  meta = {
+    description = "Distributed MultiThreaded Checkpointing";
+    longDescription = ''
+      DMTCP (Distributed MultiThreaded Checkpointing) is a tool to
+      transparently checkpointing the state of an arbitrary group of
+      programs spread across many machines and connected by sockets. It does
+      not modify the user's program or the operating system.
+    '';
+    homepage = http://dmtcp.sourceforge.net/;
+    license = "LGPL";
+  };
+}
diff --git a/pkgs/os-specific/linux/dmtcp/default.nix b/pkgs/os-specific/linux/dmtcp/default.nix
index c863be14461c..497f88a04c8b 100644
--- a/pkgs/os-specific/linux/dmtcp/default.nix
+++ b/pkgs/os-specific/linux/dmtcp/default.nix
@@ -4,13 +4,13 @@
 stdenv.mkDerivation rec {
   name = "dmtcp-${version}";
 
-  version = "1.2.0";
+  version = "2.3.1";
 
   buildInputs = [ perl python ];
 
   src = fetchurl {
-    url = "mirror://sourceforge/dmtcp/dmtcp_${version}.tar.gz";
-    sha256 = "1pw3m4l1xf887xagd0yrrnb35s372j0kvjziyy3gmx9fxpga1jzb";
+    url = "mirror://sourceforge/dmtcp/dmtcp-${version}.tar.gz";
+    sha256 = "1f83ae112e102d4fbf69dded0dfaa6daeb60c4c0c569297553785a876e95ba15";
   };
 
   preConfigure = ''
@@ -22,10 +22,12 @@ stdenv.mkDerivation rec {
       --replace /usr/bin/env $(type -p env) \
       --replace /bin/bash $(type -p bash) \
       --replace /usr/bin/perl $(type -p perl) \
-      --replace /usr/bin/python $(type -p python)
+      --replace /usr/bin/python $(type -p python) \
+      --replace "os.environ['USER']" "\"nixbld1\"" \
+      --replace "os.getenv('USER')" "\"nixbld1\""      
   '';
 
-  doCheck = true;
+  doCheck = false;
 
   meta = {
     description = "Distributed MultiThreaded Checkpointing";
