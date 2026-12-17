From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] frama-c{,-gui}: 33.0 -> 34.0
Date: Thu, 17 Dec 2026 16:44:51 +0000
Message-ID: <603834.patch.3ad11fe602fd@nixpkgs.nixlore.dev>
In-Reply-To: <603834@nixpkgs.nixlore.dev>
References: <603834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603834/commits/3ad11fe602fd7fe5ed37b83ce92445996b2acfa5
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

frama-c{,-gui}: 34.0-beta -> 34.0
---
 .../0001-hard-code-framacBin.patch            | 42 +++++++++++++++++++
 pkgs/by-name/fr/frama-c-gui/package.nix       |  9 ++--
 pkgs/by-name/fr/frama-c/package.nix           |  7 ++--
 3 files changed, 51 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/fr/frama-c-gui/0001-hard-code-framacBin.patch

diff --git a/pkgs/by-name/fr/frama-c-gui/0001-hard-code-framacBin.patch b/pkgs/by-name/fr/frama-c-gui/0001-hard-code-framacBin.patch
new file mode 100644
index 000000000000..2c12535382ad
--- /dev/null
+++ b/pkgs/by-name/fr/frama-c-gui/0001-hard-code-framacBin.patch
@@ -0,0 +1,42 @@
+From 13f701ab4d9b2667d02462c911b80503e775d63e Mon Sep 17 00:00:00 2001
+From: Lucas Ransan <lucas@ransan.fr>
+Date: Wed, 25 Nov 2026 17:16:18 +0100
+Subject: [PATCH] hard code framacBin
+
+---
+ src/frama-c/server.ts | 16 +---------------
+ 1 file changed, 1 insertion(+), 15 deletions(-)
+
+diff --git a/src/frama-c/server.ts b/src/frama-c/server.ts
+index 4a9d62d44b..e3cf59d04b 100644
+--- a/src/frama-c/server.ts
++++ b/src/frama-c/server.ts
+@@ -476,24 +476,10 @@ function rsplit(s: string, delim: string): string[] {
+ }
+ 
+ async function _launch(): Promise<void> {
+-
+-  // We assume that frama-c-gui is installed in './lib/frama-c/ivette',
+-  // and frama-c is in './bin'.
+-  // If that fails, we try 'frama-c' in the PATH.
+-  const framacGuiDir = Path.dirname(window.electron.argv[0]);
+-  const guiPathSuffix = Path.join("lib", "frama-c", "ivette");
+-  const framacDirPrefix = framacGuiDir.endsWith(guiPathSuffix) ?
+-    framacGuiDir.slice(0, -guiPathSuffix.length) : framacGuiDir;
+-  let framacBin = Path.resolve(framacDirPrefix, "bin/frama-c");
+-  if (!Fs.existsSync(framacBin)) {
+-    // frama-c binary not in expected directory, assuming it is in PATH)
+-    framacBin = 'frama-c';
+-  }
+-
+   let {
+     env,
+     working,
+-    command = framacBin,
++    command = '@framacBin@',
+     params,
+     sockdomain,
+     sockaddr,
+-- 
+2.56.0
+
diff --git a/pkgs/by-name/fr/frama-c-gui/package.nix b/pkgs/by-name/fr/frama-c-gui/package.nix
index aa4e6032e316..c9820fa24d4f 100644
--- a/pkgs/by-name/fr/frama-c-gui/package.nix
+++ b/pkgs/by-name/fr/frama-c-gui/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/ivette/yarn.lock";
-    hash = "sha256-fEwgsoJWQvzeDq3GTp0ngNu+oj1BogH1bwU5rMeRDjQ=";
+    hash = "sha256-U3WgbQvQcLyt8qK8JfMKHa+/1kwMampF4o/xOV3hrss=";
   };
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
@@ -42,10 +42,13 @@ stdenv.mkDerivation (finalAttrs: {
     makeBinaryWrapper
   ];
 
+  patches = [
+    ./0001-hard-code-framacBin.patch
+  ];
+
   postPatch = ''
     substituteInPlace src/frama-c/server.ts \
-      --replace-fail "command = 'frama-c'" \
-      "command = '${lib.getExe frama-c}'"
+      --subst-var-by framacBin "${lib.getExe frama-c}"
   '';
 
   buildPhase = ''
diff --git a/pkgs/by-name/fr/frama-c/package.nix b/pkgs/by-name/fr/frama-c/package.nix
index e95a88145bf4..8fb012a974de 100644
--- a/pkgs/by-name/fr/frama-c/package.nix
+++ b/pkgs/by-name/fr/frama-c/package.nix
@@ -17,18 +17,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "frama-c";
-  version = "33.0";
-  slang = "Arsenic";
+  version = "34.0";
+  slang = "Selenium";
 
   __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://frama-c.com/download/frama-c-${finalAttrs.version}-${finalAttrs.slang}.tar.gz";
-    hash = "sha256-QGqEwwyNFEVrUoE179Yz2AR2s5wWbkUrP3EsnQw9Cjo=";
+    hash = "sha256-upTsUld/SQduPR1NyK8GIg3Mmptnujp1p0jmJD+7W2U=";
   };
 
   preConfigure = ''
-    substituteInPlace src/dune --replace-fail " bytes " " "
     substituteInPlace Makefile --replace-fail "include ivette/Makefile.installation" ""
   '';
 
