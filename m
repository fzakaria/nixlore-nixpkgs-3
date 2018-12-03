From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron 3.0.5 crashes out with GLib-GIO-ERROR when launching open file dialog.
Date: Mon, 03 Dec 2018 21:52:53 +0000
Message-ID: <50985.c443884292@nixpkgs.nixlore.dev>
In-Reply-To: <50985@nixpkgs.nixlore.dev>
References: <50985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50985#issuecomment-443884292
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that is because the electron binary is in lib, while `wrapGAppsHook` [only searches](https://github.com/NixOS/nixpkgs/blob/aad3176fc3764be2b48a4bbf7feb31f10ad0eec6/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh#L38-L49) `bin` and `libexec`. Try adding

```diff
--- a/pkgs/development/tools/electron/default.nix
+++ b/pkgs/development/tools/electron/default.nix
@@ -38,6 +38,8 @@
 
     buildInputs = [ unzip makeWrapper ];
 
+    dontWrapGApps = true; # electron is in lib, we need to wrap it manually
+
     buildCommand = ''
       mkdir -p $out/lib/electron $out/bin
       unzip -d $out/lib/electron $src
@@ -51,7 +53,8 @@
         $out/lib/electron/electron
 
       wrapProgram $out/lib/electron/electron \
-        --prefix LD_PRELOAD : ${stdenv.lib.makeLibraryPath [ libXScrnSaver ]}/libXss.so.1
+        --prefix LD_PRELOAD : ${stdenv.lib.makeLibraryPath [ libXScrnSaver ]}/libXss.so.1 \
+        "''${gappsWrapperArgs[@]}"
     '';
   };
 
```
