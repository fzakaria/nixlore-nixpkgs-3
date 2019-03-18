From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm-7.0.1 fails tests on armv7
Date: Mon, 18 Mar 2019 16:59:22 +0000
Message-ID: <57472.c474007079@nixpkgs.nixlore.dev>
In-Reply-To: <57472@nixpkgs.nixlore.dev>
References: <57472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57472#issuecomment-474007079
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill @FRidh, just because I know you know about these things.

I know armv7 isn't "really" supported, but this definitely used to work, so...

FWIW, I have tried to disable DebugInfo tests, using the method already used to disable other tests, like this:
```
diff --git a/pkgs/development/compilers/llvm/7/llvm.nix b/pkgs/development/compilers/llvm/7/llvm.nix
index 34f8a5478d1..c7b3716aa8d 100644
--- a/pkgs/development/compilers/llvm/7/llvm.nix
+++ b/pkgs/development/compilers/llvm/7/llvm.nix
@@ -91,6 +91,10 @@ in stdenv.mkDerivation (rec {
     rm unittests/Support/DynamicLibrary/DynamicLibraryTest.cpp
   '' + ''
     patchShebangs test/BugPoint/compile-custom.ll.py
+  '' + optionalString stdenv.hostPlatform.isAarch32 ''
+    substituteInPlace unittests/DebugInfo/DWARF/CMakeLists.txt \
+      --replace "DWARFDebugInfoTest.cpp" ""
+    rm unittests/DebugInfo/DWARF/DWARFDebugInfoTest.cpp
   '';
```
But this didn't do anything. I do not know the test system for llvm though, I just tried to identify which cpp file to remove by grepping around. So maybe this is not even one of the right files, or maybe I disabled it wrong.

I have not been able to find how to disable the llvm-dwarfdump tests, also.

Hints welcome, if you have any!
