From: "seanparsons" <seanparsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron 3.0.5 crashes out with GLib-GIO-ERROR when launching open file dialog.
Date: Mon, 03 Dec 2018 21:43:01 +0000
Message-ID: <50985.c443881357@nixpkgs.nixlore.dev>
In-Reply-To: <50985@nixpkgs.nixlore.dev>
References: <50985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50985#issuecomment-443881357
X-GitHub-Login: seanparsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Here's the diff:
```
diff --git a/pkgs/development/tools/electron/default.nix b/pkgs/development/tools/electron/default.nix
index 8d0f85e2484..aa4f5e2b2c5 100644
--- a/pkgs/development/tools/electron/default.nix
+++ b/pkgs/development/tools/electron/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, libXScrnSaver, makeWrapper, fetchurl, unzip, atomEnv, gtk2, at-spi2-atk }:
+{ stdenv, libXScrnSaver, makeWrapper, wrapGAppsHook, fetchurl, unzip, atomEnv, gtk2, at-spi2-atk }:
 
 let
   version = "3.0.5";
@@ -36,7 +36,9 @@ let
       };
     }.${stdenv.hostPlatform.system} or throwSystem;
 
-    buildInputs = [ unzip makeWrapper ];
+    buildInputs = [ unzip wrapGAppsHook ];
+
+    nativeBuildInputs = [ wrapGAppsHook ];
 
     buildCommand = ''
       mkdir -p $out/lib/electron $out/bin
```

I tried it with and without the change to `buildInputs`.
