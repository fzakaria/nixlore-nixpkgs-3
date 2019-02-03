From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fortune-mod update from 1.99.1 to 2.6.2
Date: Sun, 03 Feb 2019 08:50:35 +0000
Message-ID: <55107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55107
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The version on nixpkgs is too old.

## Scripts

I try to make a pull request for this, but it is failed to build. I have no idea how to fix it.

patch: 
```
diff --git a/pkgs/tools/misc/fortune/default.nix b/pkgs/tools/misc/fortune/default.nix
index 8e955733598..81256cd0e6d 100644
--- a/pkgs/tools/misc/fortune/default.nix
+++ b/pkgs/tools/misc/fortune/default.nix
@@ -1,28 +1,25 @@
-{ stdenv, fetchurl, recode }:
+{ stdenv, fetchurl, cmake, recode }:

 stdenv.mkDerivation {
-  name = "fortune-mod-1.99.1";
+  name = "fortune-mod-2.6.2";

   src = fetchurl {
-    url = http://ftp.de.debian.org/debian/pool/main/f/fortune-mod/fortune-mod_1.99.1.orig.tar.gz;
-    sha256 = "1kpa2hgbglj5dbfasvl9wc1q3xpl91mqn3sfby46r4rwyzhswlgw";
+    url = https://github.com/shlomif/fortune-mod/archive/fortune-mod-2.6.2.tar.gz;
+    sha256 = "89223bb649ea62b030527f181539182d6a17a1a43b0cc499a52732b839f7b691";
   };

-  buildInputs = [ recode ];
+  sourceRoot = "fortune-mod-fortune-mod-2.6.2/fortune-mod";

-  preConfigure = ''
-    sed -i "s|/usr/|$out/|" Makefile
+  buildInputs = [ cmake recode ];
+
+  configureScript = ''
+    cmake -DCMAKE_INSTALL_PREFIX=$out .
   '';

   preBuild = ''
     makeFlagsArray=("CC=$CC" "REGEXDEFS=-DHAVE_REGEX_H -DPOSIX_REGEX" "LDFLAGS=")
   '';

-  postInstall = ''
-    mv $out/games/fortune $out/bin/fortune
-    rmdir $out/games
-  '';
-
   meta = with stdenv.lib; {
     description = "A program that displays a pseudorandom message from a database of quotations";
     license = licenses.bsdOriginal;
```

The failure is mainly that cmake cannot find a command defined in another cmake file. 

But if I run cmake within `nix-shell -p recode cmake`, it successes. And have another error with make.

This may fix shlomif/fortune-mod#33.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55107
