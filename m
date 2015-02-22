From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add io.js
Date: Sun, 22 Feb 2015 10:55:48 +0000
Message-ID: <6234.c75429850@nixpkgs.nixlore.dev>
In-Reply-To: <6234@nixpkgs.nixlore.dev>
References: <6234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6234#issuecomment-75429850
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed that iojs compiles a lot of stuff statically. Let's use the existing libraries present in nixpkgs instead:

```
diff --git a/pkgs/development/web/iojs/default.nix b/pkgs/development/web/iojs/default.nix
index 58368ac..3129b10 100644
--- a/pkgs/development/web/iojs/default.nix
+++ b/pkgs/development/web/iojs/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, python, utillinux, nightly ? false }:
+{ stdenv, fetchurl, python, utillinux, openssl, http-parser, zlib, nightly ? false }:

 let
   version = if nightly then "1.2.1-nightly20150213f0296933f8" else "1.2.0";
@@ -19,7 +19,9 @@ in stdenv.mkDerivation {
     sed -e 's|^#!/usr/bin/env python$|#!${python}/bin/python|g' -i configure
   '';

-  buildInputs = [ python ] ++ (optional stdenv.isLinux utillinux);
+  configureFlags = [ "--shared-openssl" "--shared-http-parser" "--shared-zlib" ];
+
+  buildInputs = [ python openssl http-parser zlib ] ++ (optional stdenv.isLinux utillinux);
   setupHook = ../nodejs/setup-hook.sh;

   meta = {
```

Still missing libuv which is not packaged, and v8 because it's still at version 3 while I think iojs requires version 4. I believe nodejs has the same problem, but well let's start fixing this in iojs.

As for stream-splitter-transforms, also nodePackages fails so I don't see the problem. Note that `nodePackages.buffertools` is version 2.1.2, while stream-splitter-transforms requires buffertools 1.1.1 which is the one failing.

So once you apply the above diff (if you agree), I'm going to merge this.
