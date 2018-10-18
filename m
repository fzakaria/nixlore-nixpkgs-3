From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lhapdf: fix for fortran interface
Date: Thu, 18 Oct 2018 17:41:09 +0000
Message-ID: <48674.patch.3d91c0f6f6f8@nixpkgs.nixlore.dev>
In-Reply-To: <48674@nixpkgs.nixlore.dev>
References: <48674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48674/commits/3d91c0f6f6f8e990e2a1a265c4b2677a96c99846
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/physics/lhapdf/default.nix |  5 +++++
 pkgs/development/libraries/physics/lhapdf/join.patch | 12 ++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/libraries/physics/lhapdf/join.patch

diff --git a/pkgs/development/libraries/physics/lhapdf/default.nix b/pkgs/development/libraries/physics/lhapdf/default.nix
index 11a2640e97c8..1f9a29982707 100644
--- a/pkgs/development/libraries/physics/lhapdf/default.nix
+++ b/pkgs/development/libraries/physics/lhapdf/default.nix
@@ -9,6 +9,11 @@ stdenv.mkDerivation rec {
     sha256 = "0bi02xcmq5as0wf0jn6i3hx0qy0hj61m02sbrbzd1gwjhpccwmvd";
   };
 
+  patches = [
+    # Fixes Fortran initpdfset interface to respect LHAPDF_DATA_PATH environment variable
+    ./join.patch
+  ];
+
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ python2 ];
 
diff --git a/pkgs/development/libraries/physics/lhapdf/join.patch b/pkgs/development/libraries/physics/lhapdf/join.patch
new file mode 100644
index 000000000000..442e6c8b217a
--- /dev/null
+++ b/pkgs/development/libraries/physics/lhapdf/join.patch
@@ -0,0 +1,12 @@
+diff --git a/include/LHAPDF/Utils.h b/include/LHAPDF/Utils.h
+--- a/include/LHAPDF/Utils.h
++++ b/include/LHAPDF/Utils.h
+@@ -85,7 +85,7 @@ namespace LHAPDF {
+     string rtn;
+     for (size_t i = 0; i < svec.size(); ++i) {
+       rtn += svec[i];
+-      if (i < svec.size()-1) rtn += ", ";
++      if (i < svec.size()-1) rtn += sep;
+     }
+     return rtn;
+   }
