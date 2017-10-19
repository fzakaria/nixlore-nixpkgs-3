From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Libabc: add new libabc package
Date: Thu, 19 Oct 2017 11:07:59 +0000
Message-ID: <30566.c337875479@nixpkgs.nixlore.dev>
In-Reply-To: <30566@nixpkgs.nixlore.dev>
References: <30566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30566#issuecomment-337875479
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what do you think about the following approach (building library and verifier in one go)?
```patch
From 847e8076b56db66dd61354e8e4c1bd44cd24624a Mon Sep 17 00:00:00 2001
From: Joerg Thalheim <joerg@thalheim.io>
Date: Thu, 19 Oct 2017 12:05:42 +0100
Subject: [PATCH] abc: build verifier and library in one package

Signed-off-by: Joerg Thalheim <joerg@thalheim.io>
---
 pkgs/applications/science/logic/abc/default.nix    | 23 +++++++------
 pkgs/applications/science/logic/abc/libabc.nix     | 40 ----------------------
 .../science/logic/abc/shared-library.patch         | 11 ++++++
 pkgs/top-level/all-packages.nix                    |  3 +-
 4 files changed, 25 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/abc/libabc.nix
 create mode 100644 pkgs/applications/science/logic/abc/shared-library.patch

diff --git a/pkgs/applications/science/logic/abc/default.nix b/pkgs/applications/science/logic/abc/default.nix
index bab9b302d7d..b95d6963652 100644
--- a/pkgs/applications/science/logic/abc/default.nix
+++ b/pkgs/applications/science/logic/abc/default.nix
@@ -1,7 +1,7 @@
-{ fetchhg, stdenv, readline }:
+{ fetchhg, stdenv, cmake, readline }:
 
 stdenv.mkDerivation rec {
-  name = "abc-verifier-${version}";
+  name = "abc-${version}";
   version = "20160818";
 
   src = fetchhg {
@@ -10,21 +10,24 @@ stdenv.mkDerivation rec {
     sha256 = "09yvhj53af91nc54gmy7cbp7yljfcyj68a87494r5xvdfnsj11gy";
   };
 
-  buildInputs = [ readline ];
-  preBuild = ''
-    export buildFlags="CC=$CC CXX=$CXX LD=$CXX"
+  buildInputs = [ cmake readline ];
+
+  patches = [ ./shared-library.patch ];
+
+  postBuild = ''
+    make libabc
   '';
-  enableParallelBuilding = true;
+
   installPhase = ''
-    mkdir -p $out/bin
-    mv abc $out/bin
+    install -D abc $out/bin/abc
+    install -D libabc.so $out/lib/libabc.so
   '';
 
   meta = {
-    description = "A tool for squential logic synthesis and formal verification";
+    description = "A library for sequential logic synthesis and formal verification";
     homepage    = "https://people.eecs.berkeley.edu/~alanmi/abc/abc.htm";
     license     = stdenv.lib.licenses.mit;
     platforms   = stdenv.lib.platforms.unix;
-    maintainers = [ stdenv.lib.maintainers.thoughtpolice ];
+    maintainers = [ stdenv.lib.maintainers.kquick ];
   };
 }
diff --git a/pkgs/applications/science/logic/abc/libabc.nix b/pkgs/applications/science/logic/abc/libabc.nix
deleted file mode 100644
index 9b2efd1b5ab..00000000000
--- a/pkgs/applications/science/logic/abc/libabc.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ fetchhg, stdenv, pkgs }:
-
-stdenv.mkDerivation rec {
-
-  # Note that this derivation provides only the library, but under the
-  # "abc" name, to associate with libabc, which conforms to the
-  # standard library dependency referencing nomenclature.  The binary
-  # is available as a separate package with the "abc-verifier" naming.
-
-  name = "abc-${version}";
-  version = "20160818";
-
-  src = fetchhg {
-    url    = "https://bitbucket.org/alanmi/abc";
-    rev    = "a2e5bc66a68a72ccd267949e5c9973dd18f8932a";
-    sha256 = "09yvhj53af91nc54gmy7cbp7yljfcyj68a87494r5xvdfnsj11gy";
-  };
-
-  preBuild = ''
-    export buildFlags="CC=$CC CXX=$CXX LD=$CXX ABC_USE_NO_READLINE=1 libabc.a"
-  '';
-
-  # n.b. the following are documented, but libabc.so is not a valid make target:
-  # ABC_USE_PIC=1 libabc.so
-
-  enableParallelBuilding = true;
-  installPhase = ''
-    mkdir -p $out/lib
-    mv libabc.a $out/lib
-    # mv libabc.so $out/lib
-  '';
-
-  meta = {
-    description = "A library for sequential logic synthesis and formal verification";
-    homepage    = "https://people.eecs.berkeley.edu/~alanmi/abc/abc.htm";
-    license     = stdenv.lib.licenses.mit;
-    platforms   = stdenv.lib.platforms.unix;
-    maintainers = [ stdenv.lib.maintainers.kquick ];
-  };
-}
diff --git a/pkgs/applications/science/logic/abc/shared-library.patch b/pkgs/applications/science/logic/abc/shared-library.patch
new file mode 100644
index 00000000000..8954c36b560
--- /dev/null
+++ b/pkgs/applications/science/logic/abc/shared-library.patch
@@ -0,0 +1,11 @@
+--- hg-archive-org/CMakeLists.txt	2017-10-19 11:25:32.940200041 +0100
++++ hg-archive/CMakeLists.txt	2017-10-19 11:32:20.239750726 +0100
+@@ -93,7 +93,7 @@
+ 
+ list(REMOVE_ITEM ABC_SRC src/base/main/main.c)
+ 
+-add_library(libabc EXCLUDE_FROM_ALL ${ABC_SRC})
++add_library(libabc SHARED EXCLUDE_FROM_ALL ${ABC_SRC})
+ abc_properties(libabc PUBLIC)
+ set_property(TARGET libabc PROPERTY OUTPUT_NAME abc)
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12d57f556b2..2e2d8d0ceb2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18481,8 +18481,7 @@ with pkgs;
 
   ### SCIENCE/LOGIC
 
-  abc = callPackage ../applications/science/logic/abc/libabc.nix {};
-  abc-verifier = callPackage ../applications/science/logic/abc {};
+  abc = callPackage ../applications/science/logic/abc {};
 
   abella = callPackage ../applications/science/logic/abella {};
 
-- 
2.14.2
```
