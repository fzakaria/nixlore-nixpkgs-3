From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy: Remove bootstrap python from closure
Date: Wed, 20 May 2020 23:09:04 +0000
Message-ID: <88454.c631784490@nixpkgs.nixlore.dev>
In-Reply-To: <88454@nixpkgs.nixlore.dev>
References: <88454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88454#issuecomment-631784490
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, [the dependencies](https://gist.github.com/emilazy/0d6c335597bdf6fb248aea524bc676b3) are from shebang lines in various stdlib files that can be executed directly (the ROT-13 module functions stand-alone, the CGI module outputs test data when ran as a script, etc.). There are a lot of these that reference `#!/usr/bin/env python3` currently that aren't getting patched out, too. An alternate approach would be patching them correctly; something like:

```diff
diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
index 888c79b16dc..09a5fd60843 100644
--- a/pkgs/development/interpreters/python/pypy/default.nix
+++ b/pkgs/development/interpreters/python/pypy/default.nix
@@ -53,9 +53,6 @@ in with passthru; stdenv.mkDerivation rec {
 
   hardeningDisable = optional stdenv.isi686 "pic";
 
-  # Remove bootstrap python from closure
-  dontPatchShebangs = true;
-
   C_INCLUDE_PATH = makeSearchPathOutput "dev" "include" buildInputs;
   LIBRARY_PATH = makeLibraryPath buildInputs;
   LD_LIBRARY_PATH = makeLibraryPath (filter (x : x.outPath != stdenv.cc.libc.outPath or "") buildInputs);
@@ -150,6 +147,13 @@ in with passthru; stdenv.mkDerivation rec {
     cp ${../sitecustomize.py} $out/lib/${libPrefix}/${sitePackages}/sitecustomize.py
   '';
 
+  preFixup = ''
+    # Fix shebangs in standard library files to avoid bringing the
+    # bootstrap Python into the package closure.
+    find $out/lib/${libPrefix} -name '*.py' \
+      -exec sed -i "1 s|^#!.*/python[23]\?$|#!$out/bin/${executable}|" {} ';'
+  '';
+
   inherit passthru;
   enableParallelBuilding = true;  # almost no parallelization without STM
 
 ```

(Untested since I don't feel like staring at a Mandelbrot set for several hours right now...)
