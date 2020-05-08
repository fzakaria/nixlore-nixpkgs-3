From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclreadline: init at 2.3.8
Date: Fri, 08 May 2020 05:18:55 +0000
Message-ID: <66830.c625635758@nixpkgs.nixlore.dev>
In-Reply-To: <66830@nixpkgs.nixlore.dev>
References: <66830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66830#issuecomment-625635758
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I would be more confident with something like this:

```patch
diff --git a/pkgs/development/interpreters/tclreadline/default.nix b/pkgs/development/interpreters/tclreadline/default.nix
index 902d2cd6332..7535de8af73 100644
--- a/pkgs/development/interpreters/tclreadline/default.nix
+++ b/pkgs/development/interpreters/tclreadline/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "tclreadline";
-  version = "2.3.7";
+  version = "2.3.8";
 
   src = fetchFromGitHub {
     owner = "flightaware";
     repo = "tclreadline";
     rev = "v${version}";
-    sha256 = "07jch0qdv6n3hdkm6zj6vrfr0dsyq562k9y41mb71gqw6hp22hhp";
+    sha256 = "2IMiWC1kvXVKAiwY64ipgf29a1lng7xvt/5xCK4pVKI=";
   };
 
   nativeBuildInputs = [
@@ -24,14 +24,13 @@ stdenv.mkDerivation rec {
     autoconf
     libtool
   ];
+
   buildInputs = [
     readline
     tcl
     tk
   ];
 
-  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
-
   configureFlags = [
     "--enable-tclshrl"
     "--enable-wishrl"
@@ -41,11 +40,15 @@ stdenv.mkDerivation rec {
     "--with-libtool=${libtool}"
   ];
 
+  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
+
   # The provided makefile leaves some references to /build/ in RPATH, so we
   # just set it manually
   preFixup = stdenv.lib.optionalString stdenv.isLinux ''
-    patchelf --set-rpath "$out/lib:${tcl}/lib:${readline}/lib" $out/bin/tclshrl
-    patchelf --set-rpath "$out/lib:${tcl}/lib:${tk}/lib:${readline}/lib" $out/bin/wishrl
+    for file in $out/bin/{wishrl,tclshrl}; do
+      newRpath=$(patchelf --print-rpath "$file" | sed -E 's#^#:#; s#:/build/[^:]+##g; s#^:##')
+      patchelf --set-rpath "$newRpath" "$file"
+    done
   '';
 
   meta = with stdenv.lib; {
```
