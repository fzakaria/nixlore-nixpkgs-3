From: "Florent Becker" <florent.becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcov : init at 29
Date: Sun, 15 Nov 2015 15:53:00 +0000
Message-ID: <11037.patch.7ff5826e0843@nixpkgs.nixlore.dev>
In-Reply-To: <11037@nixpkgs.nixlore.dev>
References: <11037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11037/commits/7ff5826e08430e1d4f27a81c5d3b493a3dfaa0a0
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/kcov/default.nix           | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/tools/analysis/kcov/default.nix

diff --git a/pkgs/development/tools/analysis/kcov/default.nix b/pkgs/development/tools/analysis/kcov/default.nix
new file mode 100644
index 000000000000..d93c64a15a9c
--- /dev/null
+++ b/pkgs/development/tools/analysis/kcov/default.nix
@@ -0,0 +1,30 @@
+{stdenv, fetchurl, cmake, pkgconfig, libelf, zlib, curl, elfutils, python, libiberty, binutils}:
+stdenv.mkDerivation rec {
+  name = "kcov-${version}";
+  version = "29";
+
+  src = fetchurl {
+    url = "https://github.com/SimonKagstrom/kcov/archive/v${version}.tar.gz";
+    sha256 = "0nspf1bfq8zv7zmcmvkbgg3c90k10qcd56gyg8ln5z64nadvha9d";
+  };
+
+  buildInputs = [ cmake pkgconfig libelf zlib curl elfutils python libiberty binutils ];
+  
+  meta = with stdenv.lib; {
+    description = "code coverage tester for compiled programs, Python scripts and shell scripts";
+
+    longDescription =
+      '' Kcov is a code coverage tester for compiled programs, Python
+      scripts and shell scripts. It allows collecting code coverage
+      information from executables without special command-line
+      arguments, and continuosly produces output from long-running
+      applications.
+      '';
+
+    homePage = http://simonkagstrom.github.io/kcov/index.html;
+    license = licenses.gpl2;
+
+    maintainers = [ maintainers.gal_bolle ];
+    };
+    
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc912375cbc8..46602d1e9cc1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5674,6 +5674,8 @@ let
 
   jenkins-job-builder = callPackage ../development/tools/continuous-integration/jenkins-job-builder { };
 
+  kcov = callPackage ../development/tools/analysis/kcov { };
+
   lcov = callPackage ../development/tools/analysis/lcov { };
 
   leiningen = callPackage ../development/tools/build-managers/leiningen { };
