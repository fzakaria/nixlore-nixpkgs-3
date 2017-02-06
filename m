From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ycmd fails to work with Atom you-complete-me plugin due to wrapper script
Date: Mon, 06 Feb 2017 04:38:23 +0000
Message-ID: <14349.c277585121@nixpkgs.nixlore.dev>
In-Reply-To: <14349@nixpkgs.nixlore.dev>
References: <14349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14349#issuecomment-277585121
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm playing around with fixing this, and I'd think something like this should work:

```diff
diff --git a/pkgs/development/tools/misc/ycmd/default.nix b/pkgs/development/tools/misc/ycmd/default.nix
index 57b4fe99b2..b9c4d4deac 100644
--- a/pkgs/development/tools/misc/ycmd/default.nix
+++ b/pkgs/development/tools/misc/ycmd/default.nix
@@ -3,6 +3,7 @@
 
 let
   inherit (python2Packages) python mkPythonDerivation waitress frozendict bottle;
+  pathFixup =  "import os; os.environ['PATH'] = ('{0}:{1}' if os.getenv('PATH', '') != '' else '{1}').format('$program_PATH', os.getenv('PATH', ''))";
 in mkPythonDerivation rec {
   name = "ycmd-2016-01-12";
   namePrefix = "";
@@ -26,7 +27,19 @@ in mkPythonDerivation rec {
 
   installPhase = ''
     mkdir -p $out/lib/ycmd/third_party $out/bin
+
     cp -r ycmd/ CORE_VERSION libclang.so.* ycm_client_support.so ycm_core.so $out/lib/ycmd/
+  '';
+
+  # Instead of using the wrapper bash script,
+  # use the original python file and setup the PATH there.
+  # We append our code after the segment injected by mkPythonDerivation.
+  # This fixes cases where text editors want to invoke `python __main__.py`,
+  # which would fail if __main__.py is replaced with a wrapper bash script.
+  postFixup = ''
+    mv $out/lib/ycmd/ycmd/{.__main__.py-wrapped,__main__.py}
+    sed -i "/import sys;import site;/a\
+    ${pathFixup}" $out/lib/ycmd/ycmd/__main__.py
     ln -s $out/lib/ycmd/ycmd/__main__.py $out/bin/ycmd
   '';
 

```
