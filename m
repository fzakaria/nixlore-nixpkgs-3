From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] cryptominisat: try darwin fix
Date: Mon, 16 Jul 2018 01:39:25 +0000
Message-ID: <43594.patch.b75cc57aa9da@nixpkgs.nixlore.dev>
In-Reply-To: <43594@nixpkgs.nixlore.dev>
References: <43594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43594/commits/b75cc57aa9da5d31e988da6f2528d6dd660166f1
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../logic/cryptominisat/darwin-rpath.patch    | 31 +++++++++++++++++++
 .../science/logic/cryptominisat/default.nix   |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/science/logic/cryptominisat/darwin-rpath.patch

diff --git a/pkgs/applications/science/logic/cryptominisat/darwin-rpath.patch b/pkgs/applications/science/logic/cryptominisat/darwin-rpath.patch
new file mode 100644
index 000000000000..45e9f04a1bd6
--- /dev/null
+++ b/pkgs/applications/science/logic/cryptominisat/darwin-rpath.patch
@@ -0,0 +1,31 @@
+From fd3b19d39f064fb5ef5410c75981160d60812c23 Mon Sep 17 00:00:00 2001
+From: Will Dietz <w@wdtz.org>
+Date: Mon, 16 Jul 2018 07:55:09 -0500
+Subject: [PATCH] CMakeLists.txt: darwin rpath touchup
+
+From minisat.
+---
+ CMakeLists.txt | 7 +++++++
+ 1 file changed, 7 insertions(+)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 6712e87f..968a194b 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -46,6 +46,13 @@ if(POLICY CMP0026)
+     cmake_policy(SET CMP0026 NEW)
+ endif()
+ 
++# Reference specific library paths used during linking for install
++if (POLICY CMP0042)
++  # Enable `MACOSX_RPATH` by default.
++  cmake_policy(SET CMP0042 NEW)
++endif()
++SET(CMAKE_INSTALL_RPATH_USE_LINK_PATH TRUE)
++
+ # -----------------------------------------------------------------------------
+ # Provide scripts dir for included cmakes to use
+ # -----------------------------------------------------------------------------
+-- 
+2.18.0
+
diff --git a/pkgs/applications/science/logic/cryptominisat/default.nix b/pkgs/applications/science/logic/cryptominisat/default.nix
index 9d80240d86f6..b066d41e7413 100644
--- a/pkgs/applications/science/logic/cryptominisat/default.nix
+++ b/pkgs/applications/science/logic/cryptominisat/default.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "fortify" ];
 
+  patches = [ ./darwin-rpath.patch ];
+
   doCheck = true;
 
   checkPhase = ''
