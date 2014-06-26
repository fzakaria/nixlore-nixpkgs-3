From: "Paul Woolcock" <pwoolcoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] add jrnl package
Date: Thu, 26 Jun 2014 15:40:30 +0000
Message-ID: <3097.patch.3dfd17d2d2b1@nixpkgs.nixlore.dev>
In-Reply-To: <3097@nixpkgs.nixlore.dev>
References: <3097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3097/commits/3dfd17d2d2b121aad0be6479739c867c1d600d11
X-GitHub-Login: pwoolcoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/jrnl/default.nix | 26 ++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 pkgs/top-level/python-packages.nix        | 36 +++++++++++++++++++++++
 3 files changed, 64 insertions(+)
 create mode 100644 pkgs/applications/office/jrnl/default.nix

diff --git a/pkgs/applications/office/jrnl/default.nix b/pkgs/applications/office/jrnl/default.nix
new file mode 100644
index 000000000000..902d372eb9d3
--- /dev/null
+++ b/pkgs/applications/office/jrnl/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, buildPythonPackage, pythonPackages }:
+
+buildPythonPackage rec {
+  name = "jrnl";
+  version = "1.8.1";
+
+  src = fetchurl {
+    url = "https://pypi.python.org/packages/source/j/jrnl/${name}-${version}.tar.gz";
+    sha256 = "bb47cc11d131ff337b5841952d71113291628efe3fbc00806f0bc58a9983fca8";
+  };
+
+  propagatedBuildInputs = [
+    pythonPackages.readline
+    pythonPackages.parsedatetime
+    pythonPackages.pytz
+    pythonPackages.six
+    pythonPackages.tzlocal
+    pythonPackages.keyring
+    pythonPackages.dateutil
+  ];
+
+  meta = {
+    description = "A command line journal application that stores your journal in a plain text file";
+    homepage = "http://maebert.github.io/jrnl";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 403521071e2b..2bff11a6cd69 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8893,6 +8893,8 @@ let
     inherit (pythonPackages) lxml;
   };
 
+  jrnl = callPackage ../applications/office/jrnl { };
+
   jwm = callPackage ../applications/window-managers/jwm { };
 
   k3d = callPackage ../applications/graphics/k3d {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8351d1c7dfbb..efbd7509864a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5899,6 +5899,22 @@ rec {
   };
 
 
+  parsedatetime = buildPythonPackage rec {
+    name = "parsedatetime-1.2";
+
+    src = fetchurl {
+      url = "https://pypi.python.org/packages/source/p/parsedatetime/${name}.tar.gz";
+      sha256 = "1b6bc97867e52df7ea95122a25a788cb37daddbc95aba4aa9084deddff0592fd";
+    };
+
+    meta = {
+      homepage = "http://github.com/bear/parsedatetime/";
+      description = "Parse human-readable date/time text";
+      platforms = stdenv.lib.platforms.all;
+    };
+  };
+
+
   pylibacl = buildPythonPackage (rec {
     name = "pylibacl-0.5.1";
 
@@ -7726,6 +7742,26 @@ rec {
   };
 
 
+  tzlocal = buildPythonPackage rec {
+    name = "tzlocal-1.1.1";
+
+    src = fetchurl {
+      url = "https://pypi.python.org/packages/source/t/tzlocal/${name}.zip";
+      sha256 = "696bfd8d7c888de039af6c6fdf86fd52e32508277d89c75d200eb2c150487ed4";
+    };
+
+    doCheck = false;
+    buildInputs = [ pythonPackages.pytz ];
+    propagatedBuildInputs = [ pythonPackages.pytz ];
+
+    meta = {
+      homepage = "https://github.com/regebro/tzlocal";
+      description = "tzinfo object for the local timezone";
+      platforms = stdenv.lib.platforms.all;
+    };
+  };
+
+
   unittest2 = buildPythonPackage rec {
     version = "0.5.1";
     name = "unittest2-${version}";
