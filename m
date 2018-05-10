From: "Reno Reckling" <exi@wthack.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add libalkimia
Date: Thu, 10 May 2018 19:58:32 +0000
Message-ID: <40300.patch.9a479afa7961@nixpkgs.nixlore.dev>
In-Reply-To: <40300@nixpkgs.nixlore.dev>
References: <40300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40300/commits/9a479afa7961315c9e8bbec7289010e370379e6b
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a necessary dependency for KMyMoney
---
 .../development/libraries/alkimia/default.nix | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/libraries/alkimia/default.nix

diff --git a/pkgs/development/libraries/alkimia/default.nix b/pkgs/development/libraries/alkimia/default.nix
new file mode 100644
index 000000000000..14bde5168394
--- /dev/null
+++ b/pkgs/development/libraries/alkimia/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl, pkgconfig, cmake, extra-cmake-modules, plasma-framework, gmp }:
+
+stdenv.mkDerivation rec {
+  name = "alkimia-${version}";
+  version = "7.0.1";
+
+  src = fetchurl {
+    url = "http://download.kde.org/stable/alkimia/${version}/src/${name}.tar.xz";
+    sha256 = "1fri76465058fgsyrmdrc3hj1javz4g10mfzqp5rsj7qncjr1i22";
+  };
+
+  sourceRoot = "${name}";
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    pkgconfig cmake extra-cmake-modules plasma-framework
+  ];
+
+  propagatedBuildInputs = [ gmp ];
+
+  meta = with stdenv.lib; {
+    description = "Common classes for handling of monetary values with arbitrary precision";
+    homepage = https://community.kde.org/Alkimia/libalkimia;
+    license = licenses.lgpl21;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ exi ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4366bd19a325..53649bd7eb55 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -482,6 +482,8 @@ with pkgs;
     inherit (xorg) libXcursor libXxf86vm libXi;
   };
 
+  alkimia = libsForQt5.callPackage ../development/libraries/alkimia { };
+
   amazon-glacier-cmd-interface = callPackage ../tools/backup/amazon-glacier-cmd-interface { };
 
   ammonite = callPackage ../development/tools/ammonite {};
