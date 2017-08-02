From: "Mark Cohen" <m@mpc.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] material-icons-ttf -> material-icons
Date: Wed, 02 Aug 2017 06:51:50 +0000
Message-ID: <27863.patch.5bf36ca473ad@nixpkgs.nixlore.dev>
In-Reply-To: <27863@nixpkgs.nixlore.dev>
References: <27863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27863/commits/5bf36ca473ad9446a9d700f190f0163089301983
X-GitHub-Login: mpcsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../data/fonts/material-icons-ttf/default.nix | 26 -------------------
 pkgs/data/fonts/material-icons/default.nix    | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 27 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/data/fonts/material-icons-ttf/default.nix
 create mode 100644 pkgs/data/fonts/material-icons/default.nix

diff --git a/pkgs/data/fonts/material-icons-ttf/default.nix b/pkgs/data/fonts/material-icons-ttf/default.nix
deleted file mode 100644
index ea44c9c79b1e..000000000000
--- a/pkgs/data/fonts/material-icons-ttf/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ stdenv, fetchFromGitHub }:
-
-stdenv.mkDerivation rec {
-  name = "material-icons-${version}";
-  version = "3.0.1";
-
-  src = fetchFromGitHub {
-    owner  = "google";
-    repo   = "material-design-icons";
-    rev    = "${version}";
-    sha256 = "17q5brcqyyc8gbjdgpv38p89s60cwxjlwy2ljnrvas5cj0s62np0";
-  };
-
-  buildCommand = ''
-    mkdir -p $out/share/fonts/truetype
-    cp $src/iconfont/*.ttf $out/share/fonts/truetype
-  '';
-
-  meta = with stdenv.lib; {
-    description = "System status icons by Google, featuring material design";
-    homepage = https://material.io/icons;
-    license = licenses.asl20;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ mpcsh ];
-  };
-}
diff --git a/pkgs/data/fonts/material-icons/default.nix b/pkgs/data/fonts/material-icons/default.nix
new file mode 100644
index 000000000000..ea44c9c79b1e
--- /dev/null
+++ b/pkgs/data/fonts/material-icons/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  name = "material-icons-${version}";
+  version = "3.0.1";
+
+  src = fetchFromGitHub {
+    owner  = "google";
+    repo   = "material-design-icons";
+    rev    = "${version}";
+    sha256 = "17q5brcqyyc8gbjdgpv38p89s60cwxjlwy2ljnrvas5cj0s62np0";
+  };
+
+  buildCommand = ''
+    mkdir -p $out/share/fonts/truetype
+    cp $src/iconfont/*.ttf $out/share/fonts/truetype
+  '';
+
+  meta = with stdenv.lib; {
+    description = "System status icons by Google, featuring material design";
+    homepage = https://material.io/icons;
+    license = licenses.asl20;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ mpcsh ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b74ee2cfd4e0..4e159ee01737 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13034,7 +13034,7 @@ with pkgs;
 
   man-pages = callPackage ../data/documentation/man-pages { };
 
-  material-icons-ttf = callPackage ../data/fonts/material-icons-ttf { };
+  material-icons = callPackage ../data/fonts/material-icons { };
 
   meslo-lg = callPackage ../data/fonts/meslo-lg {};
 
