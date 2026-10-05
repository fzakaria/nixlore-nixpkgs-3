From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dart: support sqlite3 3.9.2
Date: Mon, 05 Oct 2026 06:37:29 +0000
Message-ID: <570402.patch.3b413f2c9045@nixpkgs.nixlore.dev>
In-Reply-To: <570402@nixpkgs.nixlore.dev>
References: <570402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570402/commits/3b413f2c90458081913ea4faed7b6470dca7c497
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 .../sqlite3/default.nix                       | 95 +++++++++++--------
 1 file changed, 58 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
index 33288509712a..606e3d57eb00 100644
--- a/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
@@ -7,44 +7,58 @@
 }:
 { version, src, ... }:
 let
-  sqlcipher =
-    let
-      system-alias = {
-        aarch64-linux = "arm64.linux";
-        x86_64-linux = "x64.linux";
-      };
-    in
+  system-alias = {
+    aarch64-linux = "arm64.linux";
+    x86_64-linux = "x64.linux";
+  };
+
+  precompiled =
+    name: hashes:
     stdenv.mkDerivation {
-      name = "libsqlcipher.so";
+      name = "${name}.so";
       src = fetchurl {
-        url = "https://github.com/simolus3/sqlite3.dart/releases/download/sqlite3-${version}/libsqlcipher.${
+        url = "https://github.com/simolus3/sqlite3.dart/releases/download/sqlite3-${version}/${name}.${
           system-alias.${stdenv.hostPlatform.system} or (throw ''
-            Unsupported system for pub 'sqlite3' ('sqlcipher' dependency)
+            Unsupported system for pub 'sqlite3' ('${name}' dependency)
             Please add the system alias mapping if it exists, note that you will also have to add used version hashes for that system below'')
         }.so";
         sha256 =
-          {
-            _3_9_2-aarch64-linux = "sha256-J0qIEIBmr+Q/+XNKuiAl8KVZWnvI2sGiwXJZTiO/bQQ=";
-            _3_9_2-x86_64-linux = "sha256-nqFuWMFINfKJNuBPI51NolZuZ7fS8T+2y36K2rZiyYw=";
-            _3_9_1-aarch64-linux = "sha256-scnT0Lcjjc1YKwLNTbyh3x7FtN2HhpJaTauHQOZevVk=";
-            _3_9_1-x86_64-linux = "sha256-4Dw8iqUZzlgb/4jXIDv37xAfh2dQrNTgp78s8FWq4PE=";
-            _3_7_0-aarch64-linux = "sha256-XzJyz2ThlbdsvsiORjJuTO2bzi4YbUuwqvC/dspnLvA=";
-            _3_7_0-x86_64-linux = "sha256-ncTXhpLnz7shUSvmBkmLknrRpxPAexho/wMEp1Sja3I=";
-            _3_5_0-aarch64-linux = "sha256-m2Op1KowdxErQ9nFa1+0TIshwjBSdXdrnlsyO4mULos=";
-            _3_5_0-x86_64-linux = "sha256-GH+3MhYXTwWD7WmEHzc8wecYcaOcCXsy93UWiEjh6Eo=";
-            _3_5_2-aarch64-linux = "sha256-LMKxM9hJXdCGytVuYSro3iYbMuDwDk6fcqvzVYHD7s0=";
-            _3_5_2-x86_64-linux = "sha256-RdsYQ+ujyR16Ip72A7u2o7uavqtDC72V26pAJAxxOAk=";
-          }
-          .${"_" + (lib.replaceStrings [ "." ] [ "_" ] version) + "-" + stdenv.hostPlatform.system}
+          hashes.${"_" + (lib.replaceStrings [ "." ] [ "_" ] version) + "-" + stdenv.hostPlatform.system}
             or (throw ''
-              Unsupported version of pub 'sqlite3' ('sqlcipher' dependency '${version}')
+              Unsupported version of pub 'sqlite3' ('${name}' dependency '${version}')
               Please add sha256 here. If the sha256
               is the same with existing versions, add an alias here.
             '');
       };
       unpackPhase = ":";
-      installPhase = "mkdir -p $out/lib && cp $src $out/lib/libsqlcipher.so";
+      installPhase = "mkdir -p $out/lib && cp $src $out/lib/${name}.so";
     };
+
+  sqlcipher = precompiled "libsqlcipher" {
+    _3_9_2-aarch64-linux = "sha256-J0qIEIBmr+Q/+XNKuiAl8KVZWnvI2sGiwXJZTiO/bQQ=";
+    _3_9_2-x86_64-linux = "sha256-nqFuWMFINfKJNuBPI51NolZuZ7fS8T+2y36K2rZiyYw=";
+    _3_9_1-aarch64-linux = "sha256-scnT0Lcjjc1YKwLNTbyh3x7FtN2HhpJaTauHQOZevVk=";
+    _3_9_1-x86_64-linux = "sha256-4Dw8iqUZzlgb/4jXIDv37xAfh2dQrNTgp78s8FWq4PE=";
+    _3_7_0-aarch64-linux = "sha256-XzJyz2ThlbdsvsiORjJuTO2bzi4YbUuwqvC/dspnLvA=";
+    _3_7_0-x86_64-linux = "sha256-ncTXhpLnz7shUSvmBkmLknrRpxPAexho/wMEp1Sja3I=";
+    _3_6_0-aarch64-linux = "sha256-MHt26xqayuRRfM6iJTAiC6Pe7ez7FuWiY1ZLaqEwwp8=";
+    _3_6_0-x86_64-linux = "sha256-zQkSbJ6FGR8rT1fmwLzSMsdIH1b7HWWbeTdMytIb/vk=";
+    _3_5_0-aarch64-linux = "sha256-m2Op1KowdxErQ9nFa1+0TIshwjBSdXdrnlsyO4mULos=";
+    _3_5_0-x86_64-linux = "sha256-GH+3MhYXTwWD7WmEHzc8wecYcaOcCXsy93UWiEjh6Eo=";
+    _3_5_2-aarch64-linux = "sha256-LMKxM9hJXdCGytVuYSro3iYbMuDwDk6fcqvzVYHD7s0=";
+    _3_5_2-x86_64-linux = "sha256-RdsYQ+ujyR16Ip72A7u2o7uavqtDC72V26pAJAxxOAk=";
+  };
+
+  sqlite3mc = precompiled "libsqlite3mc" {
+    _3_9_2-aarch64-linux = "sha256-S24N5TlDXRE1Z/sNzxsTOWV5sTK2H4bwGEkLYwFDge4=";
+    _3_9_2-x86_64-linux = "sha256-na+R1GTwIofzUPaQ/xAGCH7jnnIzv5QIURNI2nkdmHQ=";
+    _3_9_1-aarch64-linux = "sha256-e2QGESsnzoVQY7Clele6GGJ4e+7dm8uUiT63ARegu0Y=";
+    _3_9_1-x86_64-linux = "sha256-ZzmjfinyCJXbLvxnJ1E/9HvOmU4tTTCYQB04mFawUeI=";
+    _3_7_0-aarch64-linux = "sha256-4Jf49FK79nnUIg2ASB/muMpflVpV+oENRSTXgww0ezk=";
+    _3_7_0-x86_64-linux = "sha256-Pf6LzQDjTHBd4UrNHBoNKDuf19IPvUmwqgGWuFodd0E=";
+    _3_6_0-aarch64-linux = "sha256-klI2qmyT034nzL4JHJjQS3lZH43DAeaoXbFdLmjB1VA=";
+    _3_6_0-x86_64-linux = "sha256-yXyIx4h3K4asxyZrSOGrdnka19Be3TT9m6z3bq6weRw=";
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sqlite3";
@@ -55,25 +69,32 @@ stdenv.mkDerivation (finalAttrs: {
     sqliteFixupHook() {
       runtimeDependencies+=('${lib.getLib sqlite}')
       ${lib.optionalString (lib.versionAtLeast version "3.5.0") "runtimeDependencies+=('${lib.getLib sqlcipher}')"}
+      ${lib.optionalString (lib.versionAtLeast version "3.6.0") "runtimeDependencies+=('${lib.getLib sqlite3mc}')"}
     }
 
     preFixupHooks+=(sqliteFixupHook)
   '';
 
   postPatch =
-    if lib.versionAtLeast version "3.5.0" then
-      ''
-        substituteInPlace lib/src/hook/compile/description.dart \
-          --replace-fail "return fromGitHub(LibraryType.sqlite3);" "return LookupSystem('sqlite3');"
+    (
+      if lib.versionAtLeast version "3.5.0" then
+        ''
+          substituteInPlace lib/src/hook/compile/description.dart \
+            --replace-fail "return fromGitHub(LibraryType.sqlite3);" "return LookupSystem('sqlite3');"
 
-        substituteInPlace lib/src/hook/compile/description.dart \
-          --replace-fail "return fromGitHub(LibraryType.sqlcipher);" "return LookupSystem('sqlcipher');"
-      ''
-    else
-      lib.optionalString (lib.versionAtLeast version "3.2.0") ''
-        substituteInPlace lib/src/hook/description.dart \
-          --replace-fail "return PrecompiledFromGithubAssets(LibraryType.sqlite3);" "return LookupSystem('sqlite3');"
-      '';
+          substituteInPlace lib/src/hook/compile/description.dart \
+            --replace-fail "return fromGitHub(LibraryType.sqlcipher);" "return LookupSystem('sqlcipher');"
+        ''
+      else
+        lib.optionalString (lib.versionAtLeast version "3.2.0") ''
+          substituteInPlace lib/src/hook/description.dart \
+            --replace-fail "return PrecompiledFromGithubAssets(LibraryType.sqlite3);" "return LookupSystem('sqlite3');"
+        ''
+    )
+    + lib.optionalString (lib.versionAtLeast version "3.6.0") ''
+      substituteInPlace lib/src/hook/compile/description.dart \
+        --replace-fail "return fromGitHub(LibraryType.sqlite3mc);" "return LookupSystem('sqlite3mc');"
+    '';
 
   installPhase = ''
     runHook preInstall
