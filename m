From: "Star Dorminey" <amabel.dorminey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-python.python: Fix packaging.
Date: Mon, 14 Jan 2019 04:13:51 +0000
Message-ID: <53923.patch.c6ecc653caff@nixpkgs.nixlore.dev>
In-Reply-To: <53923@nixpkgs.nixlore.dev>
References: <53923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53923/commits/c6ecc653caff6da877ff652474ae29e9c79b6f2f
X-GitHub-Login: sdorminey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, this extension used the JEDI backend for understanding
Python. Recently, Microsoft switched to using their Python Language
Server (https://github.com/Microsoft/python-language-server). The
extension attempts to download the latest version into the extension
folder, which failed for obvious reasons.

This change packages the language server into the extension, and
performs the necessary fixups and wrapping to make the dotnet binary
run.

Tested on Linux x86_64, but it should work on Darwin too.
---
 maintainers/maintainer-list.nix               |  5 ++
 .../misc/vscode-extensions/python/default.nix | 71 +++++++++++++++++--
 2 files changed, 70 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c1b2345b1d74..a30ebeb11ce0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3978,6 +3978,11 @@
     github = "sdll";
     name = "Sasha Illarionov";
   };
+  sdorminey = {
+    email = "amabel.dorminey@gmail.com";
+    github = "sdorminey";
+    name = "Star Dorminey";
+  };
   SeanZicari = {
     email = "sean.zicari@gmail.com";
     github = "SeanZicari";
diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
index 65130da9095b..c222d42547de 100644
--- a/pkgs/misc/vscode-extensions/python/default.nix
+++ b/pkgs/misc/vscode-extensions/python/default.nix
@@ -1,5 +1,11 @@
-{ lib, vscode-utils
-
+{ lib
+, stdenv
+, fetchurl
+, unzip
+, makeWrapper
+, icu
+, openssl
+, vscode-utils
 , pythonUseFixed ? false, python  # When `true`, the python default setting will be fixed to specified.
                                   # Use version from `PATH` for default setting otherwise.
                                   # Defaults to `false` as we expect it to be project specific most of the time.
@@ -14,6 +20,40 @@ assert ctagsUseFixed -> null != ctags;
 let
   pythonDefaultsTo = if pythonUseFixed then "${python}/bin/python" else "python";
   ctagsDefaultsTo = if ctagsUseFixed then "${ctags}/bin/ctags" else "ctags";
+
+  # The arch tag comes from 'PlatformName' defined here:
+  # https://github.com/Microsoft/vscode-python/blob/master/src/client/activation/types.ts
+  archTag =
+    if stdenv.isLinux && stdenv.isx86_64 then "linux-x64"
+    else if stdenv.isDarwin then "osx-x64"
+    else throw "Only x86_64 Linux and Darwin are supported.";
+
+  extractNuGet = { name, version, src, ... }:
+    stdenv.mkDerivation {
+      inherit name version src;
+
+      buildInputs = [ unzip ];
+      dontBuild = true;
+      unpackPhase = "unzip $src";
+      installPhase = ''
+        mkdir -p "$out"
+        chmod -R +w .
+        find . -mindepth 1 -maxdepth 1 | xargs cp -a -t "$out"
+      '';
+    };
+
+  languageServer = extractNuGet rec {
+    name="Python-Language-Server";
+    version = "0.1.75";
+    src = fetchurl {
+      url = "https://pvsc.azureedge.net/python-language-server-stable/${name}-${archTag}.${version}.nupkg";
+      sha256 = "c15937eb9e81538971794bced4d58041381d26724dc05a72b76bd7c25db5ebd5";
+    };
+  };
+
+  libPath = lib.makeLibraryPath [
+    stdenv.cc.cc.lib  # libstdc++.so.6
+  ];
 in
 
 vscode-utils.buildVscodeMarketplaceExtension {
@@ -24,6 +64,25 @@ vscode-utils.buildVscodeMarketplaceExtension {
     sha256 = "1cf3yll2hfililcwq6avscgi35caccv8m8fdsvzqdfrggn5h41h4";
   };
 
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ languageServer icu openssl ];
+  dontPatchELF = true;
+
+  buildPhase = ''
+    mkdir -p "languageServer.${languageServer.version}"
+    cp -R --no-preserve=ownership ${languageServer}/* "languageServer.${languageServer.version}"
+    chmod -R +wx "languageServer.${languageServer.version}"
+
+    patchelf \
+      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      --set-rpath "${libPath}" \
+      "languageServer.${languageServer.version}/Microsoft.Python.LanguageServer"
+  '';
+
+  fixupPhase = ''
+    wrapProgram `find $out -name Microsoft.Python.LanguageServer` --prefix LD_LIBRARY_PATH ":" ${icu}/lib:${openssl.out}/lib
+  '';
+
   postPatch = ''
     # Patch `packages.json` so that nix's *python* is used as default value for `python.pythonPath`.
     substituteInPlace "./package.json" \
@@ -34,8 +93,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
       --replace "\"default\": \"ctags\"" "\"default\": \"${ctagsDefaultsTo}\""
   '';
 
-    meta = with lib; {
-      license = licenses.mit;
-      maintainers = [ maintainers.jraygauthier ];
-    };
+  meta = with lib; {
+    license = licenses.mit;
+    maintainers = [ maintainers.jraygauthier maintainers.sdorminey ];
+  };
 }
