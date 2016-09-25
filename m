From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] llvm_39: fix on darwin
Date: Sun, 25 Sep 2016 15:34:22 +0000
Message-ID: <18907.c249428292@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907#issuecomment-249428292
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't really paying attention to Darwin code before. Perhaps with this atop:

``` diff
diff --git a/pkgs/development/compilers/llvm/3.9/llvm.nix b/pkgs/development/compilers/llvm/3.9/llvm.nix
index 22dea61..bf154d1 100644
--- a/pkgs/development/compilers/llvm/3.9/llvm.nix
+++ b/pkgs/development/compilers/llvm/3.9/llvm.nix
@@ -86,8 +86,9 @@ in stdenv.mkDerivation rec {
       --replace "\''${_IMPORT_PREFIX}/lib/libLLVM-" "$lib/lib/libLLVM-"
   ''
   + stdenv.lib.optionalString (stdenv.isDarwin && enableSharedLibraries) ''
-    install_name_tool -id $out/lib/libLLVM.dylib $out/lib/libLLVM.dylib
-    ln -s $out/lib/libLLVM.dylib $out/lib/libLLVM-${version}.dylib
+    moveToOutput "lib/libLLVM.dylib" "$lib"
+    install_name_tool -id "$lib/lib/libLLVM.dylib" "$lib/lib/libLLVM.dylib"
+    ln -s "$lib/lib/libLLVM.dylib" "$lib/lib/libLLVM-${version}.dylib"
   '';

   enableParallelBuilding = true;
```
