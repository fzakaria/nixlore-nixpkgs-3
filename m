From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postman: 7.0.7 -> 7.6.0
Date: Wed, 21 Aug 2019 13:05:35 +0000
Message-ID: <67115.c523447970@nixpkgs.nixlore.dev>
In-Reply-To: <67115@nixpkgs.nixlore.dev>
References: <67115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67115#issuecomment-523447970
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> oh yea, stdenv.cc.cc, guess you will need stdenv :(. Good atempt though :)
> 
> you could try to do `ORIGIN=$(patch-elf --print-rpath $file); patch-elf --set-rpath "libPath:$ORIGIN" $file` but that's kind of ugly, but it would prevent you from destroying the default patching.

Not sure if I'm reading this correctly, but it doesn't seem to work
``` diff
diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
index b56cdf6c811..15038bdfbc7 100644
--- a/pkgs/development/web/postman/default.nix
+++ b/pkgs/development/web/postman/default.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
     patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" _Postman
 
     for file in $(find . -type f \( -name \*.node -o -name _Postman -o -name \*.so\* \) ); do
-      patchelf --set-rpath ${libPath}:$out/share/postman $file || true
+      ORIGIN=$(patchelf --print-rpath $file); patchelf --set-rpath "libPath:$ORIGIN" $file || true
     done
     popd
   '';
```

`./result/bin/postman: error while loading shared libraries: libgtk-3.so.0: cannot open shared object file: No such file or directory`

Furthermore, is breaking the default patching even a concern with binary packages like this?
