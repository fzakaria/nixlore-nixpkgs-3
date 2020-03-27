From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] xrdesktop: init at 0.14.0
Date: Fri, 27 Mar 2020 20:48:53 +0000
Message-ID: <83527.patch.9ebf26a1e751@nixpkgs.nixlore.dev>
In-Reply-To: <83527@nixpkgs.nixlore.dev>
References: <83527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83527/commits/9ebf26a1e751e0aefd09463a50e38399ff1d909a
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/xrdesktop/default.nix           | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/libraries/xrdesktop/default.nix

diff --git a/pkgs/development/libraries/xrdesktop/default.nix b/pkgs/development/libraries/xrdesktop/default.nix
new file mode 100644
index 000000000000..d2d4dbcec014
--- /dev/null
+++ b/pkgs/development/libraries/xrdesktop/default.nix
@@ -0,0 +1,44 @@
+{ fetchgit
+, stdenv
+, meson
+, ninja
+, cmake
+, pkgconfig
+, gobject-introspection
+, cairo
+, gtk3
+, gdk-pixbuf
+, gxr
+, python3
+, python38Packages
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xrdesktop";
+  version = "0.14.0";
+  
+  src = fetchgit {
+    url = "https://gitlab.freedesktop.org/xrdesktop/xrdesktop.git";
+    rev = version;
+    sha256 = "0zzg53rlccyyndy8v7k2qs7j9xsa4hfm96g8lxqar63w3ivrqcss";
+  };
+  
+  propagatedBuildInputs = [
+    gtk3
+    cairo
+    gdk-pixbuf
+    gxr
+    (python3.withPackages(ps: with ps; [ pygobject3 ]))
+    python38Packages.pygobject3
+  ];
+  
+  nativeBuildInputs = [
+    meson
+    ninja
+    cmake
+    pkgconfig
+    gobject-introspection
+  ];
+
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 28db1fdf0d38..5350f2463bfa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15091,6 +15091,8 @@ in
 
   xml-tooling-c = callPackage ../development/libraries/xml-tooling-c { };
 
+  xrdesktop = callPackage ../development/libraries/xrdesktop { };
+
   xlslib = callPackage ../development/libraries/xlslib { };
 
   xvidcore = callPackage ../development/libraries/xvidcore { };
