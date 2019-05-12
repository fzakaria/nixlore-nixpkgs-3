From: "ryan4729" <ryan4729@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libsForQt5.quazip: replace patch with qmakeFlags
Date: Sun, 12 May 2019 09:43:36 +0000
Message-ID: <61355.patch.97a9a23597dc@nixpkgs.nixlore.dev>
In-Reply-To: <61355@nixpkgs.nixlore.dev>
References: <61355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61355/commits/97a9a23597dcd85c516a5f62932c6910da56d8e0
X-GitHub-Login: ryan4729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/quazip/darwin.patch | 21 -------------------
 pkgs/development/libraries/quazip/default.nix |  3 ++-
 2 files changed, 2 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/development/libraries/quazip/darwin.patch

diff --git a/pkgs/development/libraries/quazip/darwin.patch b/pkgs/development/libraries/quazip/darwin.patch
deleted file mode 100644
index 4c44b213b5d6..000000000000
--- a/pkgs/development/libraries/quazip/darwin.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/quazip.pro b/quazip.pro
-index 86d4587..50e7464 100644
---- a/quazip.pro
-+++ b/quazip.pro
-@@ -1,3 +1,2 @@
- TEMPLATE=subdirs
--SUBDIRS=quazip qztest
--qztest.depends = quazip
-+SUBDIRS=quazip
-diff --git a/quazip/quazip.pro b/quazip/quazip.pro
-index eb68954..0bff551 100644
---- a/quazip/quazip.pro
-+++ b/quazip/quazip.pro
-@@ -106,3 +106,7 @@ symbian {
-         BLD_INF_RULES.prj_exports += "$$header $$exportheaders.path/$$basename(header)"
-     }
- }
-+
-+macx {
-+    LIBS += -lz
-+}
diff --git a/pkgs/development/libraries/quazip/default.nix b/pkgs/development/libraries/quazip/default.nix
index 212c6d98acf4..067d6bbd5dfb 100644
--- a/pkgs/development/libraries/quazip/default.nix
+++ b/pkgs/development/libraries/quazip/default.nix
@@ -10,11 +10,12 @@ stdenv.mkDerivation rec {
     rev = version;
     sha256 = "1p6khy8fn9bwp14l6wd3sniwwm5v216l8xncfb7a6psjzvq5ypy6";
   };
-  patches = [ ./darwin.patch ];
 
   buildInputs = [ zlib qtbase ];
   nativeBuildInputs = [ qmake ]
     ++ stdenv.lib.optional stdenv.isDarwin fixDarwinDylibNames;
+  qmakeFlags = [ "quazip/quazip.pro" ]
+    ++ stdenv.lib.optional stdenv.isDarwin [ "LIBS=-lz" ];
 
   meta = with stdenv.lib; {
     description = "Provides access to ZIP archives from Qt programs";
