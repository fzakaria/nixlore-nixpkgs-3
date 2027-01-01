From: "Liam Murphy" <liampm32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libftdi1: fix Darwin build
Date: Fri, 01 Jan 2027 02:56:51 +0000
Message-ID: <610027.patch.e98a86fe1b1e@nixpkgs.nixlore.dev>
In-Reply-To: <610027@nixpkgs.nixlore.dev>
References: <610027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610027/commits/e98a86fe1b1e3f19e4933aebb34566196c872d65
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libftdi1/link-python-library.patch     | 31 +++++++++++++++++++
 pkgs/by-name/li/libftdi1/package.nix          |  6 +++-
 2 files changed, 36 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/li/libftdi1/link-python-library.patch

diff --git a/pkgs/by-name/li/libftdi1/link-python-library.patch b/pkgs/by-name/li/libftdi1/link-python-library.patch
new file mode 100644
index 000000000000..9dcdd5834e78
--- /dev/null
+++ b/pkgs/by-name/li/libftdi1/link-python-library.patch
@@ -0,0 +1,31 @@
+From: Yegor Yefremov <yegorslists@xxxxxxxxxxxxxx>
+
+LINK_PYTHON_LIBRARY=ON was a silent no-op. It linked ${PYTHON_LIBRARIES},
+a FindPythonLibs variable, but f7ed9dd ("rework Python development files
+detection") replaced find_package(PythonLibs) with find_package(Python3),
+which exports Python3_LIBRARIES instead. The variable has been empty ever
+since, so the option expanded to nothing.
+
+Link the imported target Python3::Python instead. That needs the Development
+component, which is already being requested.
+
+Assisted-by: Claude:claude-opus-5
+---
+ python/CMakeLists.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/python/CMakeLists.txt b/python/CMakeLists.txt
+index 75c930b..8220827 100644
+--- a/python/CMakeLists.txt
++++ b/python/CMakeLists.txt
+@@ -17,7 +17,7 @@ swig_add_library(pyftdi1 LANGUAGE python SOURCES ftdi1.i)
+ swig_link_libraries(pyftdi1 ftdi1)
+ 
+ if (LINK_PYTHON_LIBRARY)
+-    swig_link_libraries(pyftdi1 ${PYTHON_LIBRARIES})
++    swig_link_libraries(pyftdi1 Python3::Python)
+ elseif (APPLE)
+     set_target_properties(pyftdi1 PROPERTIES LINK_FLAGS "-undefined dynamic_lookup")
+ endif ()
+-- 
+2.34.1
diff --git a/pkgs/by-name/li/libftdi1/package.nix b/pkgs/by-name/li/libftdi1/package.nix
index f7159bc7f57c..43e93db27b83 100644
--- a/pkgs/by-name/li/libftdi1/package.nix
+++ b/pkgs/by-name/li/libftdi1/package.nix
@@ -30,7 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ivZGnwu5yyrRI20HDOWEMPqD8VtHODt9CeIXLd69pbI=";
   };
 
-  patches = [ ./swig-4.5-compat.patch ];
+  patches = [
+    # http://developer.intra2net.com/mailarchive/html/libftdi/2026/msg00020.html
+    ./link-python-library.patch
+    ./swig-4.5-compat.patch
+  ];
 
   strictDeps = true;
 
