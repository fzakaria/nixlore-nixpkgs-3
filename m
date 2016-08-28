From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: fix ncurses compilation error
Date: Sun, 28 Aug 2016 17:21:05 +0000
Message-ID: <17842.c242986975@nixpkgs.nixlore.dev>
In-Reply-To: <17842@nixpkgs.nixlore.dev>
References: <17842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17842#issuecomment-242986975
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you apply this diff to your PR?

``` diff
diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index 5ae5eb1..68f93c2 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -361,7 +361,7 @@ rec {
     http://ftp.ntua.gr/pub/sagemath/src/

     # Old versions
-    http://sagemath.org/src-old/
+    http://old.files.sagemath.org/src-old/
   ];

   # MySQL mirrors
```
