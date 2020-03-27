From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] gxr: init at 0.14.0
Date: Fri, 27 Mar 2020 20:48:52 +0000
Message-ID: <83527.patch.0986ca570911@nixpkgs.nixlore.dev>
In-Reply-To: <83527@nixpkgs.nixlore.dev>
References: <83527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83527/commits/0986ca5709118894a31171f813a83fbdf05996f2
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gxr/default.nix | 52 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/libraries/gxr/default.nix

diff --git a/pkgs/development/libraries/gxr/default.nix b/pkgs/development/libraries/gxr/default.nix
new file mode 100644
index 000000000000..3e7fb23616c0
--- /dev/null
+++ b/pkgs/development/libraries/gxr/default.nix
@@ -0,0 +1,52 @@
+{ fetchgit
+, stdenv
+, meson
+, ninja
+, cmake
+, pkgconfig
+, gobject-introspection
+, xrdesktop
+, vulkan-headers
+, vulkan-loader
+, gulkan
+, gtk3
+, json-glib
+, openxr-loader
+, glew
+, glfw3
+, cairo
+, xorg
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gxr";
+  version = xrdesktop.version;
+  
+  src = fetchgit {
+    url = "https://gitlab.freedesktop.org/xrdesktop/gxr.git";
+    rev = version;
+    sha256 = "1rd9a349grydi0x22f38dfjr1q8a7p4m3hlpm2mzj7qvibblajq0";
+  };
+  
+  propagatedBuildInputs = [
+    gtk3
+    gulkan
+    vulkan-headers
+    vulkan-loader
+    openxr-loader
+    json-glib
+    glew
+    glfw3
+    cairo
+    xorg.libXtst
+    xorg.libX11
+  ];
+  
+  nativeBuildInputs = [
+    meson
+    ninja
+    cmake
+    pkgconfig
+    gobject-introspection
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a496d53803b..28db1fdf0d38 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15178,6 +15178,8 @@ in
 
   gulkan = callPackage ../development/libraries/gulkan { };
 
+  gxr = callPackage ../development/libraries/gxr { };
+
   ### DEVELOPMENT / LIBRARIES / AGDA
 
   agda = callPackage ../build-support/agda {
