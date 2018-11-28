From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add mill build tool
Date: Wed, 28 Nov 2018 20:04:37 +0000
Message-ID: <51110.c442585844@nixpkgs.nixlore.dev>
In-Reply-To: <51110@nixpkgs.nixlore.dev>
References: <51110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51110#issuecomment-442585844
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@scalavision
There are still few problems. Using `${src}` will hardcode output path of `fetchurl` into your `installPhase`, then you can't override `mill.overrideAttrs (_: { src = ...; })`. The solution is to use `$src` which is substituted by bash from environment variable.

Other problem is that `propagatedBuildInputs` doesn't work for `nix-env`. The solution here is to use `makeWrapper`.

Finally, `meta.platforms` depends on what platforms your actual `jre` implementation can be built for.

I propose following fixes:

```diff
diff --git a/pkgs/development/tools/build-managers/mill/default.nix b/pkgs/development/tools/build-managers/mill/default.nix
index 933a7e56cca..97910d22cb3 100644
--- a/pkgs/development/tools/build-managers/mill/default.nix
+++ b/pkgs/development/tools/build-managers/mill/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchurl, jre }:
+{ stdenv, fetchurl, jre, makeWrapper }:
+
 stdenv.mkDerivation rec {
   name = "mill-${version}";
   version = "0.3.5";
@@ -8,11 +9,9 @@ stdenv.mkDerivation rec {
     sha256 = "19ka81f6vjr85gd8cadn0fv0i0qcdspx2skslfksklxdxs2gasf8";
   };

-  propagatedBuildInputs = [ jre ] ;
+  nativeBuildInputs = [ makeWrapper ];

-  unpackPhase = ''
-    # Skipping unpackphase, nothing to unpack
-  '';
+  unpackPhase = "true";

   dontConfigure = true;

@@ -20,9 +19,9 @@ stdenv.mkDerivation rec {

   installPhase = ''
     runHook preInstall
-    mkdir -p $out/bin
-    cp ${src} $out/bin/mill
-    chmod +x $out/bin/mill
+    install -Dm555 "$src" "$out/bin/.mill-wrapped"
+    # can't use wrapProgram because it sets --argv0
+    makeWrapper "$out/bin/.mill-wrapped" "$out/bin/mill" --prefix PATH : ${stdenv.lib.makeBinPath [ jre ]}
     runHook postInstall
   '';

@@ -31,7 +30,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     description = "A build tool for Scala, Java and more";
     maintainers = with maintainers; [ scalavision ];
-    platforms = platforms.unix;
+    inherit (jre.meta) platforms;
   };
-
 }
```
