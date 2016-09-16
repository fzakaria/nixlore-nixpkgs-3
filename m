From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-fonts: 2015-11-18 -> 2016-08-30
Date: Fri, 16 Sep 2016 22:54:58 +0000
Message-ID: <18499.rc79264093@nixpkgs.nixlore.dev>
In-Reply-To: <18499.patch.c015c2910693@nixpkgs.nixlore.dev>
References: <18499@nixpkgs.nixlore.dev> <18499.patch.c015c2910693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18499#discussion_r79264093
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/google-fonts/default.nix b/pkgs/data/fonts/google-fonts/default.nix
> @@ -18,10 +20,6 @@ stdenv.mkDerivation rec {
>      chmod -x $dest/*.ttf
>    '';
>  
> -  outputHashAlgo = "sha256";
> -  outputHashMode = "recursive";
> -  outputHash = "0q03gg0sh2mljlbmhamnxz28d13znh9dzca84p554s7pwg6z4wca";

Heh, this simpler solution also seems to work just fine:

``` patch
diff --git a/pkgs/data/fonts/google-fonts/default.nix b/pkgs/data/fonts/google-fonts/default.nix
index 802c287..81f9ed8 100644
--- a/pkgs/data/fonts/google-fonts/default.nix
+++ b/pkgs/data/fonts/google-fonts/default.nix
@@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
     sha256 = "0c20vcsd0jki8drrim68z2ca0cxli4wyh1i1gyg4iyac0a0v8wx3";
   };

+  outputHashAlgo = "sha256";
+  outputHashMode = "recursive";
+  outputHash = "1dj3z9l3bcvs7hbpvmd1lppwzxsbfg9lilvkmn5h5wxfmragywpy";
+
   phases = [ "unpackPhase" "installPhase" ];

   installPhase = ''
@@ -18,6 +22,7 @@ stdenv.mkDerivation rec {
     mkdir -p $dest
     find . -name "*.ttf" -exec cp -v {} $dest \;
     chmod -x $dest/*.ttf
+    touch -t 197001010000 $dest/*.ttf
   '';

   meta = with stdenv.lib; {
```
