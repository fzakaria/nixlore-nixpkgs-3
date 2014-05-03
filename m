From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell's glib library does not build on Darwin
Date: Sat, 03 May 2014 23:16:17 +0000
Message-ID: <2486.c42119009@nixpkgs.nixlore.dev>
In-Reply-To: <2486@nixpkgs.nixlore.dev>
References: <2486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2486#issuecomment-42119009
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed with:

``` patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff5816a..6bd5f41 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5085,10 +5085,10 @@ let

   libiconv = callPackage ../development/libraries/libiconv { };

-  libiconvOrEmpty = if libiconvOrNull == null then [] else [libiconv];
+  libiconvOrEmpty = if libiconvOrNull == null || stdenv.isDarwin then [] else [libiconv];

   libiconvOrNull =
-    if gcc.libc or null != null || stdenv.isGlibc
+    if gcc.libc or null != null || stdenv.isGlibc || stdenv.isDarwin
     then null
     else libiconv;

```

Should I make a pull request for this change?  I'm not sure we ever want to use GNU's libiconv on darwin.
