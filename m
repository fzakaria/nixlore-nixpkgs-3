From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nspr doesn't cross compile
Date: Mon, 19 Nov 2018 01:39:56 +0000
Message-ID: <50656.c439747152@nixpkgs.nixlore.dev>
In-Reply-To: <50656@nixpkgs.nixlore.dev>
References: <50656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50656#issuecomment-439747152
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe try this?

```diff
diff --git a/pkgs/development/libraries/nspr/default.nix b/pkgs/development/libraries/nspr/default.nix
index 9cb7d701b9d..d3107077b38 100644
--- a/pkgs/development/libraries/nspr/default.nix
+++ b/pkgs/development/libraries/nspr/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl
+{ stdenv, buildPackages, fetchurl
 , CoreServices ? null }:
 
 let version = "4.20"; in
@@ -14,6 +14,8 @@ stdenv.mkDerivation {
   outputs = [ "out" "dev" ];
   outputBin = "dev";
 
+  configurePlatforms = [ ];
+
   preConfigure = ''
     cd nspr
   '' + stdenv.lib.optionalString stdenv.isDarwin ''
@@ -24,7 +26,13 @@ stdenv.mkDerivation {
   configureFlags = [
     "--enable-optimize"
     "--disable-debug"
-  ] ++ stdenv.lib.optional stdenv.is64bit "--enable-64bit";
+  ] ++ stdenv.lib.optional stdenv.is64bit "--enable-64bit"
+    ++ stdenv.lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    "--host=${stdenv.buildPlatform.config}"
+    "--target=${stdenv.hostPlatform.config}"
+  ];
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
 
   postInstall = ''
     find $out -name "*.a" -delete
```

I haven't looked too closely (nor do I know much about cross compiling) but it seems like nspr's configure doesn't really follow the autotools convention / meaning of build / host / target.
