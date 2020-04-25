From: "Amanjeev Sethi" <aj@amanjeev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] adds: jetbrains toolbox
Date: Sat, 25 Apr 2020 18:57:29 +0000
Message-ID: <86020.patch.b52f0e7fb3fd@nixpkgs.nixlore.dev>
In-Reply-To: <86020@nixpkgs.nixlore.dev>
References: <86020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86020/commits/b52f0e7fb3fd44cf72beb8042e833e3222f1f724
X-GitHub-Login: amanjeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/default.nix             | 16 +++---
 .../editors/jetbrains/toolbox.nix             | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 66 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/applications/editors/jetbrains/toolbox.nix

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 259c6e29c30e..86f5a6a4ce79 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, callPackage, fetchurl
 , python
 , jdk, cmake, libxml2, zlib, python3, ncurses5
+, autoPatchelfHook, unzip
 }:
 
 with stdenv.lib;
@@ -82,22 +83,25 @@ let
     lib.overrideDerivation (mkJetBrainsProduct {
       inherit name version src wmClass jdk;
       product = "Toolbox";
-
+      
       meta = with stdenv.lib; {
         homepage = "https://www.jetbrains.com/toolbox-app/";
         inherit description license;
         longDescription = "Manage your tools the easy way";
         maintainers = with maintainers; [ loskutov ];
-        platforms = platforms.linux;
+        platforms = platforms.linux;   
       };
     }) (attrs: {
+
+     
       patchPhase = ("") +  optionalString (stdenv.isLinux) ''
-        echo "Empty patchPhase";
+        echo "Empty patchPhase"
       '';
 
       installPhase = ''
-        mkdir -p $out/{bin,share}
-        cp -a . $out/bin
+        pwd
+        ls -lsah jetbrains-toolbox
+        install -m755 -D jetbrains-toolbox $out/bin/jetbrains-toolbox
       '';
     });
 
@@ -290,7 +294,7 @@ in
     description = "Manage your tools the easy way";
     license = stdenv.lib.licenses.unfree;
     src = fetchurl {
-      url = "https://download.jetbrains.com/toolbox/${name}.tar.gz";
+      url = "https://download.jetbrains.com/toolbox/${name}.tar.gz?platform=linux";
       sha256 = "65a7e446c339de361bf713880b2fb3953de8adeb95a10c9bb4100fcbb249cdf2"; 
     };
     wmClass = "jetbrains-toolbox";
diff --git a/pkgs/applications/editors/jetbrains/toolbox.nix b/pkgs/applications/editors/jetbrains/toolbox.nix
new file mode 100644
index 000000000000..f45d7cee978a
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/toolbox.nix
@@ -0,0 +1,54 @@
+{ lib, stdenv, callPackage, fetchurl
+, autoPatchelfHook, gnutar, glibc, gcc-unwrapped, zlib, fuse
+}:
+
+stdenv.mkDerivation rec {
+  name = "jetbrains-toolbox-${version}";
+  version = "1.17.6802";
+  description = "Manage your JetBrains IDEs";
+
+  dontStrip = true;
+
+  src = fetchurl {
+    # https://download.jetbrains.com/toolbox/jetbrains-toolbox-1.17.6802.tar.gz
+    url = "https://download.jetbrains.com/toolbox/${name}.tar.gz";
+    sha256 = "65a7e446c339de361bf713880b2fb3953de8adeb95a10c9bb4100fcbb249cdf2";
+  };
+
+  nativeBuildInputs = [
+    fuse
+    glibc
+    zlib
+    gnutar
+    autoPatchelfHook
+  ];
+
+  # Required at running time
+  buildInputs = [
+    fuse
+    glibc
+    zlib
+    glibc
+    gcc-unwrapped
+  ];
+
+  
+
+  unpackPhase = ''
+    mkdir jetbrains-toolbox
+    tar -zxvf $src -C jetbrains-toolbox --strip-components 1
+  '';
+
+  installPhase = ''
+    ls -lsah
+    ls -lsah $src
+    ls -lsah jetbrains-toolbox
+    install -m755 -D jetbrains-toolbox/jetbrains-toolbox $out/jetbrains-toolbox
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://www.jetbrains.com/toolbox-app/";
+    platforms = platforms.linux;
+    license = licenses.unfree;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d4e517bbd7d6..3515e4cdfd8e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19351,6 +19351,8 @@ in
 
   goffice = callPackage ../development/libraries/goffice { };
 
+  jetbrains-toolbox = callPackage ../applications/editors/jetbrains/toolbox.nix { };
+
   jetbrains = (recurseIntoAttrs (callPackages ../applications/editors/jetbrains {
     jdk = jetbrains.jdk;
   }) // {
