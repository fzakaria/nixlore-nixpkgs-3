From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] triton-cpu: format with nixfmt
Date: Tue, 29 Dec 2026 00:07:04 +0000
Message-ID: <608739.patch.e501bc8de54b@nixpkgs.nixlore.dev>
In-Reply-To: <608739@nixpkgs.nixlore.dev>
References: <608739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608739/commits/e501bc8de54b1e35fe94a4ab815310540f30cf8b
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229000704.HpjKrnehX2Wqnw59JuVV5YTlEQuz3AkvwrF_-uyEFj0@z>

---
 .../python-modules/triton-cpu/default.nix     | 65 +++++++++++--------
 pkgs/top-level/python-packages.nix            |  2 +-
 2 files changed, 39 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/python-modules/triton-cpu/default.nix b/pkgs/development/python-modules/triton-cpu/default.nix
index cf09e03ebf16..5c03d81c0bb6 100644
--- a/pkgs/development/python-modules/triton-cpu/default.nix
+++ b/pkgs/development/python-modules/triton-cpu/default.nix
@@ -32,43 +32,55 @@ let
     hash = "sha256-XO9KmgpWBO3h9oz+V2Wur6/QtfNJ2GiYXs20dJBY3Ts=";
   };
 
-  llvm = runCommand "triton-llvm" {
-    nativeBuildInputs = [ gnutar ];
-  } ''
-    mkdir -p "$out"
-    tar --strip-components=1 -xzf "${llvmArchive}" -C "$out"
-    test -d "$out/include"
-    test -d "$out/lib"
-    test -x "$out/bin/FileCheck"
-  '';
+  llvm =
+    runCommand "triton-llvm"
+      {
+        nativeBuildInputs = [ gnutar ];
+      }
+      ''
+        mkdir -p "$out"
+        tar --strip-components=1 -xzf "${llvmArchive}" -C "$out"
+        test -d "$out/include"
+        test -d "$out/lib"
+        test -x "$out/bin/FileCheck"
+      '';
 
   jsonArchive = fetchurl {
     url = "https://github.com/nlohmann/json/releases/download/v3.11.3/include.zip";
     hash = "sha256-oiRh0TEZrFx48gXT3x2xNAPljOG7F5TtyTE2dzE/Sp0=";
   };
 
-  json = runCommand "triton-json" {
-    nativeBuildInputs = [ unzip ];
-  } ''
-    mkdir -p "$out"
-    unzip -q "${jsonArchive}" -d "$out"
-    test -d "$out/include/nlohmann"
-  '';
+  json =
+    runCommand "triton-json"
+      {
+        nativeBuildInputs = [ unzip ];
+      }
+      ''
+        mkdir -p "$out"
+        unzip -q "${jsonArchive}" -d "$out"
+        test -d "$out/include/nlohmann"
+      '';
 in
 buildPythonPackage (finalAttrs: {
   pname = "triton-cpu";
   version = "3.8.0";
   pyproject = true;
   src = fetchFromGitHub {
-  owner = "triton-lang";
-  repo = "triton-cpu";
-  tag = "v${finalAttrs.version}";
-  hash = "sha256-3u0qi+j2zAJwGiJV6C0Ef7QeWC+RTBvQZSrdsmhQRP4=";
+    owner = "triton-lang";
+    repo = "triton-cpu";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3u0qi+j2zAJwGiJV6C0Ef7QeWC+RTBvQZSrdsmhQRP4=";
   };
 
-  
-  build-system = [setuptools nanobind];
-  nativeBuildInputs = [cmake ninja git];
+  build-system = [
+    setuptools
+    nanobind
+  ];
+  nativeBuildInputs = [
+    cmake
+    ninja
+    git
+  ];
   buildInputs = [
     libxml2.dev
     ncurses
@@ -92,7 +104,6 @@ buildPythonPackage (finalAttrs: {
     substituteInPlace pyproject.toml \
     --replace-fail 'cmake>=3.20,<4.0' 'cmake>=3.20' \
     --replace-fail 'nanobind==2.10.2' 'nanobind' 
-      '';
-  pythonImportsCheck = [ "triton" ];  
-}
-)
\ No newline at end of file
+  '';
+  pythonImportsCheck = [ "triton" ];
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c49d3d7fde8c..0f47c30cad58 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21759,7 +21759,7 @@ self: super: with self; {
 
   triton-cuda = self.triton.override { cudaSupport = true; };
   triton-cpu = callPackage ../development/python-modules/triton-cpu { };
-  
+
   triton-kernels = callPackage ../development/python-modules/triton-kernels { };
 
   triton-no-cuda = self.triton.override { cudaSupport = false; };
