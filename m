From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghc prebuilt: Add 7.8.4, 7.10.3 and 8.2.1, and make consistent style
Date: Mon, 25 Dec 2017 15:46:31 +0000
Message-ID: <29688.c353876832@nixpkgs.nixlore.dev>
In-Reply-To: <29688@nixpkgs.nixlore.dev>
References: <29688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29688#issuecomment-353876832
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 following fixes your current error, but resulting $out/bin/ghc still needs patchelfed libs:

```
$ git diff
diff --git a/pkgs/development/compilers/ghc/7.10.3-binary.nix b/pkgs/development/compilers/ghc/7.10.3-binary.nix
index 1711531fae1..a7a5bd17cfb 100644
--- a/pkgs/development/compilers/ghc/7.10.3-binary.nix
+++ b/pkgs/development/compilers/ghc/7.10.3-binary.nix
@@ -87,9 +87,9 @@ stdenv.mkDerivation rec {

       sed -i "s|/usr/bin/perl|perl\x00        |" ghc-${version}/ghc/stage2/build/tmp/ghc-stage2
       sed -i "s|/usr/bin/gcc|gcc\x00        |" ghc-${version}/ghc/stage2/build/tmp/ghc-stage2
-      for prog in ld ar gcc strip ranlib; do
-        find . -name "setup-config" -exec sed -i "s@/usr/bin/$prog@$(type -p $prog)@g" {} \;
-      done
+      #for prog in ld ar gcc strip ranlib; do
+        #find . -name "setup-config" -exec sed -i "s@/usr/bin/$prog@$(type -p $prog)@g" {} \;
+      #done
     '';

   configurePlatforms = [ ];

```
