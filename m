From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: `chktex` cannot find its configuration file
Date: Thu, 07 Apr 2016 22:55:08 +0000
Message-ID: <10377.c207127969@nixpkgs.nixlore.dev>
In-Reply-To: <10377@nixpkgs.nixlore.dev>
References: <10377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10377#issuecomment-207127969
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @vcunat 
When explicitly adding `chktex` to `texlive.combine` there are checksum errors. The following patch fixes it for me:

``` patch
diff --git a/pkgs/tools/typesetting/tex/texlive-new/fixedHashes.nix b/pkgs/tools/typesetting/tex/texlive-new/fixedHashes.nix
index 130c063..3134f9d 100644
--- a/pkgs/tools/typesetting/tex/texlive-new/fixedHashes.nix
+++ b/pkgs/tools/typesetting/tex/texlive-new/fixedHashes.nix
@@ -353,8 +353,8 @@
 "bibtexu.doc-2015"="yppzw0banxngki9dzgm7dlm8cr9vnxya";
 "bundledoc-3.2"="k3x1sdf7244dr1zi3san9xmvislq7k8x";
 "bundledoc.doc-3.2"="fkw0kw3wzyrl2gs3rdq5hrrk8yjsjznd";
-"chktex-1.7.2"="ap8080aajx0wdi73i6cni1ysczlbmd52";
-"chktex.doc-1.7.2"="c1992w9jc2hyhgj3vkhivhhifqppdmrv";
+"chktex-1.7.4"="8a92aw3pmfm3jwyjyx4w67igj60hnyr3";
+"chktex.doc-1.7.4"="d1992w9jc2hyhgj3vkhivhhifqppdmrv";
 "ctan_chk.doc-1.0"="m4i1vj19h48zyk9pxadfq1qrwmvqy3i1";
 "ctanify-1.5"="5shi1i1vm1anxzqhy0s673vin786fba7";
 "ctanify.doc-1.5"="bnb9bfq1b1hmi5nyqxvs9r55psamjayb";
diff --git a/pkgs/tools/typesetting/tex/texlive-new/pkgs.nix b/pkgs/tools/typesetting/tex/texlive-new/pkgs.nix
index 62de54c..f2448c7 100644
--- a/pkgs/tools/typesetting/tex/texlive-new/pkgs.nix
+++ b/pkgs/tools/typesetting/tex/texlive-new/pkgs.nix
@@ -3212,10 +3212,10 @@ tl: { # no indentation
   version = "0.1";
 };
 "chktex" = {
-  md5.run = "5985f5a591f03571f3d644afbfd40355";
-  md5.doc = "e4f8696eb259ddf7fe980bdb215fee0e";
+  md5.run = "8263d8aeff53dacb7214615f53e025db";
+  md5.doc = "f4f8696eb259ddf7fe980bdb215fee0e";
   hasRunfiles = true;
-  version = "1.7.2";
+  version = "1.7.4";
 };
 "chletter" = {
   stripPrefix = 0;
```

With that, `chktex` does not give the `Illegal verbosity level` error anymore.
