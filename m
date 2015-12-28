From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add ding the dictionary lookup
Date: Mon, 28 Dec 2015 21:31:16 +0000
Message-ID: <11989.c167661800@nixpkgs.nixlore.dev>
In-Reply-To: <11989@nixpkgs.nixlore.dev>
References: <11989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11989#issuecomment-167661800
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd personally change the following:

``` diff
diff --git a/pkgs/applications/misc/ding/default.nix b/pkgs/applications/misc/ding/default.nix
index 72f1106..5162550 100644
--- a/pkgs/applications/misc/ding/default.nix
+++ b/pkgs/applications/misc/ding/default.nix
@@ -1,11 +1,5 @@
-{
-aspell,
-gnugrep,
-fetchurl,
-stdenv,
-tk,
-tre
-}:
+{ stdenv, fetchurl, makeWrapper, aspell, gnugrep, tk, tre }:
+
 stdenv.mkDerivation rec {
   name = "ding-1.8";

@@ -14,13 +8,7 @@ stdenv.mkDerivation rec {
     sha256 = "00z97ndwmzsgig9q6y98y8nbxy76pyi9qyj5qfpbbck24gakpz5l";
   };

-  buildInputs = [
-    tk
-    tre
-    aspell
-  ];
-
-  phases = "unpackPhase patchPhase installPhase";
+  buildInputs = [ aspell tk tre makeWrapper ];

   patches = [ ./dict.patch ];

@@ -42,11 +30,13 @@ stdenv.mkDerivation rec {
     cp ding.1 $out/share/man/man1/
     cp ding.png $out/share/pixmaps/
     cp ding.desktop $out/share/applications/
+
+    wrapProgram $out/bin/ding --prefix PATH : "${gnugrep}/bin"
   '';

   meta = {
     description = "Simple and fast dictionary lookup tool";
     license = stdenv.lib.licenses.gpl2Plus;
-    maintainers = with stdenv.lib.maintainers; [exi];
+    maintainers = with stdenv.lib.maintainers; [ exi ];
   };
 }
```
