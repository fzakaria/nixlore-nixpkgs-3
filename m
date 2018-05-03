From: "hlolli" <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glogg: init at 1.1.4
Date: Thu, 03 May 2018 13:22:13 +0000
Message-ID: <39923.patch.a282854145b7@nixpkgs.nixlore.dev>
In-Reply-To: <39923@nixpkgs.nixlore.dev>
References: <39923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39923/commits/a282854145b76b5fe60b94509924315c2927d22d
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          |  5 ++++
 pkgs/applications/misc/glogg/default.nix | 30 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 3 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/misc/glogg/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5f47c859a8ec..073bd493ffbe 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1577,6 +1577,11 @@
     email = "t@larkery.com";
     name = "Tom Hinton";
   };
+  hlolli = {
+    email = "hlolli@gmail.com";
+    github = "hlolli";
+    name = "Hlöðver Sigurðsson";
+  };
   hodapp = {
     email = "hodapp87@gmail.com";
     github = "Hodapp87";
diff --git a/pkgs/applications/misc/glogg/default.nix b/pkgs/applications/misc/glogg/default.nix
new file mode 100644
index 000000000000..f91c0dea3e2d
--- /dev/null
+++ b/pkgs/applications/misc/glogg/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl, qt5, boost }:
+
+stdenv.mkDerivation rec {
+
+  name = "glogg-1.1.4";
+  
+  src = fetchurl {
+    url = "http://glogg.bonnefon.org/files/${name}.tar.gz";
+    sha256 = "0c1ddc72ebfc255bbb246446fb7be5b0fd1bb1594c70045c3e537cb6d274965b";
+  };
+
+  buildInputs = [ qt5.qmake boost ];
+
+  qmakeFlags = [ "glogg.pro" ];
+
+  installCommand = ''
+    make install INSTALL_ROOT=$out
+  '';
+
+  meta = {
+    description = "The fast, smart log explorer";
+    longDescription = ''
+      A multi-platform GUI application to browse and search through long or complex log files. It is designed with programmers and system administrators in mind. glogg can be seen as a graphical, interactive combination of grep and less.
+    '';
+    homepage = http://glogg.bonnefon.org/;
+    license = stdenv.lib.licenses.gpl3Plus;
+    maintainers = [ stdenv.lib.maintainers.hlolli ];
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a582ffa2eec4..277d7563e820 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2525,6 +2525,8 @@ with pkgs;
 
   glmark2 = callPackage ../tools/graphics/glmark2 { };
 
+  glogg = callPackage ../applications/misc/glogg { };
+
   glxinfo = callPackage ../tools/graphics/glxinfo { };
 
   gmvault = callPackage ../tools/networking/gmvault { };
