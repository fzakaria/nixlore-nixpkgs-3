From: "John Ericson" <git@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] Visual Studio and Windows SDKs: Hack case normalize
Date: Thu, 31 Oct 2019 13:31:18 +0000
Message-ID: <72366.patch.59e2be0ce2b5@nixpkgs.nixlore.dev>
In-Reply-To: <72366@nixpkgs.nixlore.dev>
References: <72366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72366/commits/59e2be0ce2b5b23635e0b414f6e70ec4e4c4144d
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/sdks/default.nix | 24 +++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/os-specific/windows/sdks/default.nix b/pkgs/os-specific/windows/sdks/default.nix
index 3b3abffd1e93..0985dd4351f3 100644
--- a/pkgs/os-specific/windows/sdks/default.nix
+++ b/pkgs/os-specific/windows/sdks/default.nix
@@ -49,6 +49,15 @@ let
     else if platform.isAarch64 then "ARM64"
     else throw "missing platform";
 
+  # TODO(@Ericson2314): Need a better solution for case-insensativity.
+  forceLower = dir: ''
+    for file in "${dir}"/*; do
+      if [[ "''${file}" != "''${file,,}" ]]; then
+        mv "''${file}" "''${file,,}"
+      fi
+    done
+  '';
+
   mkCrt = variant: let
     versionShort = "14.16";
     version = "${versionShort}.27023";
@@ -122,6 +131,10 @@ in lib.makeExtensible (self: {
       mv Contents/VC/Auxiliary "$aux"
       mv Contents/Common7 "$common7"
     '';
+    preFixup = ''
+      ${forceLower "$out/lib"}
+      ${forceLower "$dev/include"}
+    '';
   };
 
   inherit manifest manifestFile;
@@ -155,6 +168,9 @@ in lib.makeExtensible (self: {
       mkdir "$out"
       mv "$msiTemp/Program Files/Windows Kits/10/Lib/${version}/um/${convArchLower stdenvNoCC.hostPlatform}" "$out/lib"
     '';
+    preFixup = ''
+      ${forceLower "$out/lib"}
+    '';
   };
 
   windowsSdkStoreAppLibs = let
@@ -196,6 +212,10 @@ in lib.makeExtensible (self: {
       mkdir "$dev"
       mv "$msiTempHeaders/Program Files/Windows Kits/10/Include/${version}/${shortName}" "$dev/include"
     '';
+    preFixup = ''
+      ${forceLower "$out/lib"}
+      ${forceLower "$dev/include"}
+    '';
   };
 
   ucrt = let
@@ -234,5 +254,9 @@ in lib.makeExtensible (self: {
     '' + lib.optionalString (!static) ''
       mv "$msiTemp/Program Files/Windows Kits/10/bin/${version}/${convArchLower stdenvNoCC.hostPlatform}/${shortName}"/* "$out/lib/"
     '';
+    preFixup = ''
+      ${forceLower "$out/lib"}
+      ${forceLower "$dev/include"}
+    '';
   };
 })
