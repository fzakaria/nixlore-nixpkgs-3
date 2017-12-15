From: "Yurii Rashkovskii" <yrashk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] camlistore: 0.9 -> perkeep 20170505
Date: Fri, 15 Dec 2017 04:25:38 +0000
Message-ID: <32697.patch.13b30b26ad13@nixpkgs.nixlore.dev>
In-Reply-To: <32697@nixpkgs.nixlore.dev>
References: <32697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32697/commits/13b30b26ad13f94a32cc6124ff93553382c0b86f
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

camlistore has been renamed to perkeep
---
 pkgs/applications/misc/camlistore/default.nix | 35 -------------------
 pkgs/applications/misc/perkeep/default.nix    | 31 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 32 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/applications/misc/camlistore/default.nix
 create mode 100644 pkgs/applications/misc/perkeep/default.nix

diff --git a/pkgs/applications/misc/camlistore/default.nix b/pkgs/applications/misc/camlistore/default.nix
deleted file mode 100644
index d90e8a6dba66..000000000000
--- a/pkgs/applications/misc/camlistore/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ stdenv, lib, go, fetchgit, git, buildGoPackage }:
-
-buildGoPackage rec {
-  name = "camlistore-${version}";
-  version = "0.9";
-
-  src = fetchgit {
-    url = "https://github.com/camlistore/camlistore";
-    rev = "refs/tags/${version}";
-    sha256 = "1ypplr939ny9drsdngapa029fgak0wic8sbna588m79cbl17psya";
-    leaveDotGit = true;
-  };
-
-  buildInputs = [ git ];
-
-  goPackagePath = "";
-  buildPhase = ''
-    cd go/src/camlistore
-    go run make.go
-  '';
-
-  installPhase = ''
-    mkdir -p $bin/bin
-    rm bin/README
-    cp bin/* $bin/bin
-  '';
-
-  meta = with stdenv.lib; {
-    description = "A way of storing, syncing, sharing, modelling and backing up content";
-    homepage = https://camlistore.org;
-    license = licenses.asl20;
-    maintainers = with maintainers; [ cstrahan ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/applications/misc/perkeep/default.nix b/pkgs/applications/misc/perkeep/default.nix
new file mode 100644
index 000000000000..3b64cf4aa6c0
--- /dev/null
+++ b/pkgs/applications/misc/perkeep/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, lib, go_1_8, fetchzip, git }:
+
+stdenv.mkDerivation rec {
+  name = "perkeep-${version}";
+  version = "20170505";
+
+  src = fetchzip {
+    url = "https://perkeep.org/dl/monthly/camlistore-${version}-src.zip";
+    sha256 = "1vliyvkyzmhdi6knbh8rdsswmz3h0rpxdpq037jwbdbkjccxjdwa";
+  };
+
+  buildInputs = [ git go_1_8 ];
+
+  goPackagePath = "";
+  buildPhase = ''
+    go run make.go
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp bin/* $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A way of storing, syncing, sharing, modelling and backing up content (née Camlistore)";
+    homepage = https://perkeep.org;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ cstrahan ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e7a56bd75da..59c083f4ebb1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14121,7 +14121,7 @@ with pkgs;
     openjpeg = openjpeg_1;
   };
 
-  camlistore = callPackage ../applications/misc/camlistore { };
+  perkeep = callPackage ../applications/misc/perkeep { };
 
   canto-curses = callPackage ../applications/networking/feedreaders/canto-curses { };
 
