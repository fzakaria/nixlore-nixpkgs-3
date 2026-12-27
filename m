From: "Joon515" <18922187822@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepseek-harness: add CUA runtime library path to native SDK
Date: Sun, 27 Dec 2026 11:41:09 +0000
Message-ID: <608013.patch.92efd374f87b@nixpkgs.nixlore.dev>
In-Reply-To: <608013@nixpkgs.nixlore.dev>
References: <608013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608013/commits/92efd374f87b69d9d32001b828b7a9b318d01fae
X-GitHub-Login: Joon515
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: DeepSeek Harness deepseek-v4.1-flash
---
 pkgs/by-name/de/deepseek-harness/package.nix | 26 ++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
index f4f2c12a39d1..98eec771519f 100644
--- a/pkgs/by-name/de/deepseek-harness/package.nix
+++ b/pkgs/by-name/de/deepseek-harness/package.nix
@@ -5,8 +5,12 @@
   curl,
   fetchFromGitHub,
   fetchPnpmDeps,
+  libx11,
+  libxi,
+  libxkbcommon,
   makeBinaryWrapper,
   nodejs_24,
+  patchelf,
   pnpm_11,
   pnpmBuildHook,
   pnpmConfigHook,
@@ -19,6 +23,14 @@ let
   runtimePath = lib.makeBinPath (
     [ pnpm_11 ] ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ]
   );
+  # Cua Driver's prebuilt native SDK (used by the experimental
+  # cua-driver-native computer-use provider) links libX11, libXi and
+  # libxkbcommon at runtime but ships no RUNPATH.
+  cuaRuntimeLibs = lib.makeLibraryPath [
+    libx11
+    libxi
+    libxkbcommon
+  ];
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "deepseek-harness";
@@ -63,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     pnpmBuildHook
     pnpm_11
     makeBinaryWrapper
+    patchelf
   ];
 
   preBuild = ''
@@ -84,6 +97,19 @@ stdenv.mkDerivation (finalAttrs: {
     # Drop dangling symlinks from optional cross-platform packages.
     find $out/libexec/dsh/node_modules/.pnpm -type l ! -exec test -e {} \; -delete
 
+    # Point the Cua Driver native SDK at the Nix-store runtime libraries so
+    # the Host can dlopen it without LD_LIBRARY_PATH. Node already loads libc
+    # and libgcc_s; only libX11, libXi and libxkbcommon are missing.
+    cua_sdk_found=0
+    for so in $(find $out/libexec/dsh/node_modules -type f -name libcua_driver_sdk.so); do
+      patchelf --set-rpath "${cuaRuntimeLibs}" "$so"
+      cua_sdk_found=1
+    done
+    if [ "$cua_sdk_found" -eq 0 ]; then
+      echo "error: libcua_driver_sdk.so not found in deepseek-harness node_modules" >&2
+      exit 1
+    fi
+
     # Mirror workspace packages to the root node_modules so the loader's bare import() resolves.
     shopt -s nullglob
     store_scopes=("$out/libexec/dsh/node_modules/.pnpm/node_modules/"@*/)
