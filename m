From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.30.2 -> 1.31.0
Date: Wed, 06 Feb 2019 23:13:09 +0000
Message-ID: <55362.c461226034@nixpkgs.nixlore.dev>
In-Reply-To: <55362@nixpkgs.nixlore.dev>
References: <55362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55362#issuecomment-461226034
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I get `libstdc++.so.6 => not found` as well.

Guess we can fix that later.

Edit:

Wait that actually is a problem :smile: 

You said https://github.com/NixOS/nixpkgs/pull/52419 was a fix for this?
Looks better than what people usually do like
```
diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
index ebcf8af0627..54f77cf58a8 100644
--- a/pkgs/applications/editors/vscode/default.nix
+++ b/pkgs/applications/editors/vscode/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, fetchurl, unzip, atomEnv, makeDesktopItem,
-  gtk2, wrapGAppsHook, libXScrnSaver, libxkbfile, libsecret,
+  gtk2, wrapGAppsHook, libXScrnSaver, libxkbfile, libsecret, at-spi2-atk,
   isInsiders ? false }:
 
 let
@@ -27,6 +27,7 @@ let
     "${lib.makeLibraryPath [libsecret]}/libsecret-1.so.0"
     "${lib.makeLibraryPath [libXScrnSaver]}/libXss.so.1"
     "${lib.makeLibraryPath [libxkbfile]}/libxkbfile.so.1"
+    "${lib.makeLibraryPath [at-spi2-atk]}"
     "$out/lib/vscode"
   ];
 
@@ -126,6 +127,9 @@ in
       keymapping.node"
 
       ln -s ${lib.makeLibraryPath [libsecret]}/libsecret-1.so.0 $out/lib/vscode/libsecret-1.so.0
+
+       wrapProgram $out/lib/vscode/${executableName} \
+        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ stdenv.cc.cc ]}
     '';
 
     meta = with stdenv.lib; {

```
