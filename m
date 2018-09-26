From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added TEXMF variable to environment for tex wrappers, fixes #19279
Date: Wed, 26 Sep 2018 06:25:05 +0000
Message-ID: <47370.c424599315@nixpkgs.nixlore.dev>
In-Reply-To: <47370@nixpkgs.nixlore.dev>
References: <47370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47370#issuecomment-424599315
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the problem is that ```mtxrun``` requires cache being present for paths defined in ```texmfcnf.lua```. Setting ```TEXMF``` makes it not require cache anymore. The proper solution is to generate the cache. Please try this:
```diff
diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index 8a01ac74414..a5a25a9a6dd 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -235,6 +235,17 @@ in buildEnv {
         ln -s -t . ../texmf/doc/"$d"/*
       )
     done
+  '' +
+  # MkIV uses its own lookup mechanism and we need to initialize
+  # caches for it. Unsetting TEXMFCNF is needed to let mtxrun
+  # determine it from kpathsea so that the config path is given with
+  # "selfautodir:" as it will be in runtime. This is important because
+  # the cache is identified by a hash of this path.
+  ''
+    (
+      unset TEXMFCNF
+      mtxrun --generate
+    )
   ''
     + bin.cleanBrokenLinks
   ;
```
