From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] triton-cpu: 3.9.0rc1 and patch prebuilt LLVM binaries
Date: Tue, 29 Dec 2026 00:07:06 +0000
Message-ID: <608739.patch.1c8a95cc31f1@nixpkgs.nixlore.dev>
In-Reply-To: <608739@nixpkgs.nixlore.dev>
References: <608739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608739/commits/1c8a95cc31f10a98669037abfd3a67f4d09768fb
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/triton-cpu/default.nix     | 41 +++++++++++--------
 1 file changed, 24 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/triton-cpu/default.nix b/pkgs/development/python-modules/triton-cpu/default.nix
index c2f62ca87a9f..f6b01d8ab82a 100644
--- a/pkgs/development/python-modules/triton-cpu/default.nix
+++ b/pkgs/development/python-modules/triton-cpu/default.nix
@@ -12,7 +12,7 @@
   git,
   fetchurl,
   unzip,
-  gnutar,
+  autoPatchelfHook,
   runCommand,
   libxml2,
   ncurses,
@@ -28,22 +28,29 @@ let
   };
 
   llvmArchive = fetchurl {
-    url = "https://oaitriton.blob.core.windows.net/public/llvm-builds/llvm-62b7cf96-ubuntu-x64-2.tar.gz";
-    hash = "sha256-XO9KmgpWBO3h9oz+V2Wur6/QtfNJ2GiYXs20dJBY3Ts=";
+    url = "https://oaitriton.blob.core.windows.net/public/llvm-builds/llvm-18f9e623-ubuntu-x64-2.tar.gz";
+    hash = "sha256-eoxQUReQVfa20qbbqkKX0v8s9uiovxd1GOvCzquduM0=";
   };
 
-  llvm =
-    runCommand "triton-llvm"
-      {
-        nativeBuildInputs = [ gnutar ];
-      }
-      ''
-        mkdir -p "$out"
-        tar --strip-components=1 -xzf "${llvmArchive}" -C "$out"
-        test -d "$out/include"
-        test -d "$out/lib"
-        test -x "$out/bin/FileCheck"
-      '';
+  llvm = stdenv.mkDerivation {
+    pname = "triton-llvm";
+    version = "18f9e623";
+    src = llvmArchive;
+    nativeBuildInputs = [ autoPatchelfHook ];
+    buildInputs = [
+      stdenv.cc.cc.lib
+      zlib
+    ];
+    dontConfigure = true;
+    dontBuild = true;
+    installPhase = ''
+      mkdir -p "$out"
+      cp -a . "$out/"
+      test -d "$out/include"
+      test -d "$out/lib"
+      test -x "$out/bin/FileCheck"
+    '';
+  };
 
   jsonArchive = fetchurl {
     url = "https://github.com/nlohmann/json/releases/download/v3.11.3/include.zip";
@@ -63,13 +70,13 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "triton-cpu";
-  version = "3.8.0";
+  version = "3.9.0rc1";
   pyproject = true;
   src = fetchFromGitHub {
     owner = "triton-lang";
     repo = "triton-cpu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3u0qi+j2zAJwGiJV6C0Ef7QeWC+RTBvQZSrdsmhQRP4=";
+    hash = "sha256-qyd/OErzL7z7Y7xS+CfbrpH4wgyUAbiTaWz62A8aw78=";
   };
 
   build-system = [
