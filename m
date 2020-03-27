From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] gulkan: init at 0.14.0
Date: Fri, 27 Mar 2020 20:48:51 +0000
Message-ID: <83527.patch.9f1702608242@nixpkgs.nixlore.dev>
In-Reply-To: <83527@nixpkgs.nixlore.dev>
References: <83527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83527/commits/9f1702608242954fbf1b46b597fdf6f00e94f2ee
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gulkan/default.nix | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/libraries/gulkan/default.nix

diff --git a/pkgs/development/libraries/gulkan/default.nix b/pkgs/development/libraries/gulkan/default.nix
new file mode 100644
index 000000000000..6cfa41181955
--- /dev/null
+++ b/pkgs/development/libraries/gulkan/default.nix
@@ -0,0 +1,52 @@
+{ fetchgit
+, stdenv
+, meson
+, ninja
+, cmake
+, pkgconfig
+, gobject-introspection
+, xrdesktop
+, gtk3
+, gdk-pixbuf
+, cairo
+, graphene
+, vulkan-headers
+, vulkan-loader
+, glew
+, glfw3
+, shaderc
+, json-glib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gulkan";
+  version = xrdesktop.version;
+  
+  src = fetchgit {
+    url = "https://gitlab.freedesktop.org/xrdesktop/gulkan.git";
+    rev = version;
+    sha256 = "12n5d259mh5h58yi26g2jq0dhybw2gwx7ha75jmlrnq3ccrkfb00";
+  };
+  
+  propagatedBuildInputs = [
+    gtk3
+    gdk-pixbuf
+    cairo
+    graphene
+    vulkan-headers
+    vulkan-loader
+    glew
+    glfw3
+    shaderc
+    json-glib
+    gobject-introspection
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
index f75fb2cf1818..1a496d53803b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15176,6 +15176,8 @@ in
     mail = callPackage ../development/libraries/gsignond/plugins/mail.nix { };
   };
 
+  gulkan = callPackage ../development/libraries/gulkan { };
+
   ### DEVELOPMENT / LIBRARIES / AGDA
 
   agda = callPackage ../build-support/agda {
