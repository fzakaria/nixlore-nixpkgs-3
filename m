From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual: use a better relaxng validation tool #4966
Date: Sun, 03 Apr 2016 10:06:58 +0000
Message-ID: <14320.c204932225@nixpkgs.nixlore.dev>
In-Reply-To: <14320@nixpkgs.nixlore.dev>
References: <14320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14320#issuecomment-204932225
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me personally it's more comfortable to run this per-file, although it generates spurious warnings on cross-file references:

``` diff
diff --git a/doc/default.nix b/doc/default.nix
index ddbee65..c0d0ef7 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -68,8 +68,7 @@ stdenv.mkDerivation {
     echo ${nixpkgsVersion} > .version

     # validate against relaxng schema
-    xmllint --nonet --xinclude --noxincludenode manual.xml --output manual-full.xml
-    ${jing}/bin/jing ${docbook5}/xml/rng/docbook/docbook.rng manual-full.xml
+    find -name '*.xml' | xargs ${jing}/bin/jing ${docbook5}/xml/rng/docbook/docbookxi.rng

     dst=$out/share/doc/nixpkgs
     mkdir -p $dst
```
