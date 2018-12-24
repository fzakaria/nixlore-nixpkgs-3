From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idris on mac needs some additions in the wrapper
Date: Mon, 24 Dec 2018 23:17:36 +0000
Message-ID: <52796.c449777556@nixpkgs.nixlore.dev>
In-Reply-To: <52796@nixpkgs.nixlore.dev>
References: <52796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52796#issuecomment-449777556
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you try the following?
```diff
diff --git i/pkgs/development/idris-modules/idris-wrapper.nix w/pkgs/development/idris-modules/idris-wrapper.nix
index f395bcd95d7..761cfb4ffcf 100644
--- i/pkgs/development/idris-modules/idris-wrapper.nix
+++ w/pkgs/development/idris-modules/idris-wrapper.nix
@@ -1,4 +1,4 @@
-{ lib, symlinkJoin, makeWrapper, idris-no-deps, gcc, gmp }:
+{ stdenv, lib, symlinkJoin, makeWrapper, idris-no-deps, gmp }:
 
 symlinkJoin {
   inherit (idris-no-deps) name src meta;
@@ -6,7 +6,7 @@ symlinkJoin {
   buildInputs = [ makeWrapper ];
   postBuild = ''
     wrapProgram $out/bin/idris \
-      --run 'export IDRIS_CC=''${IDRIS_CC:-${lib.getBin gcc}/bin/gcc}' \
-      --suffix LIBRARY_PATH : ${lib.makeLibraryPath [ gmp ]}
+      --run 'export IDRIS_CC=''${IDRIS_CC:-${stdenv.cc}/bin/cc}' \
+      --suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ gmp ]}
   '';
 }
```
