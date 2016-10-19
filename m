From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] league-of-moveable-type: fix raleway integration
Date: Wed, 19 Oct 2016 19:18:16 +0000
Message-ID: <19688.c254913332@nixpkgs.nixlore.dev>
In-Reply-To: <19688@nixpkgs.nixlore.dev>
References: <19688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19688#issuecomment-254913332
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like @rycee said, I would do the following: 

``` patch
diff --git a/pkgs/data/fonts/league-of-moveable-type/default.nix b/pkgs/data/fonts/league-of-moveable-type/default.nix
index 4228105..684f837 100644
--- a/pkgs/data/fonts/league-of-moveable-type/default.nix
+++ b/pkgs/data/fonts/league-of-moveable-type/default.nix
@@ -21,10 +21,10 @@ stdenv.mkDerivation rec {
   sourceRoot = ".";

   installPhase = ''
-    mkdir -p $out/share/fonts/truetype
-    cp */*.otf $out/share/fonts/truetype
+    mkdir -p $out/share/fonts/opentype
+    cp */*.otf $out/share/fonts/opentype
     # for Raleway, where the fonts are already in /share/…
-    cp */share/fonts/truetype/*.otf $out/share/fonts/truetype
+    cp */share/fonts/truetype/*.otf $out/share/fonts/opentype
   '';

   meta = {
```
