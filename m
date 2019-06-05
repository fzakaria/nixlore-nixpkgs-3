From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: sh: fix (patch a test to be able to install again)
Date: Wed, 05 Jun 2019 14:36:23 +0000
Message-ID: <62667.rc290772110@nixpkgs.nixlore.dev>
In-Reply-To: <62667.patch.927e9d4ff2a7@nixpkgs.nixlore.dev>
References: <62667@nixpkgs.nixlore.dev> <62667.patch.927e9d4ff2a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62667#discussion_r290772110
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sh/default.nix b/pkgs/development/python-modules/sh/default.nix
> @@ -11,7 +11,7 @@ buildPythonPackage rec {
>  
>    # Disable tests that fail on Darwin
>    # Some of the failures are due to Nix using GNU coreutils
> -  patches = [ ./disable-broken-tests-darwin.patch ];
> +  patches = [ ./disable-broken-tests.patch ];

I think we could apply https://github.com/amoffat/sh/pull/468:
```diff
diff --git i/pkgs/development/python-modules/sh/default.nix w/pkgs/development/python-modules/sh/default.nix
index 964386564e4..aa18f07e49e 100644
--- i/pkgs/development/python-modules/sh/default.nix
+++ w/pkgs/development/python-modules/sh/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi, python, coverage, lsof, glibcLocales }:
+{ stdenv, buildPythonPackage, fetchPypi, fetchpatch, python, coverage, lsof, glibcLocales }:
 
 buildPythonPackage rec {
   pname = "sh";
@@ -9,9 +9,17 @@ buildPythonPackage rec {
     sha256 = "1z2hx357xp3v4cv44xmqp7lli3frndqpyfmpbxf7n76h7s1zaaxm";
   };
 
-  # Disable tests that fail on Darwin
-  # Some of the failures are due to Nix using GNU coreutils
-  patches = [ ./disable-broken-tests-darwin.patch ];
+  patches = [
+    # Disable tests that fail on Darwin
+    # Some of the failures are due to Nix using GNU coreutils
+    ./disable-broken-tests-darwin.patch
+    # Fix tests for Python 3.7. See: https://github.com/amoffat/sh/pull/468
+    (fetchpatch {
+      url = "https://github.com/amoffat/sh/commit/b6202f75706473f02084d819e0765056afa43664.patch";
+      sha256 = "1kzxyxcc88zhgn2kmfg9yrbs4n405b2jq7qykb453l52hy10vi94";
+      excludes = [ ".travis.yml" ];
+    })
+  ];
 
   postPatch = ''
     sed -i 's#/usr/bin/env python#${python.interpreter}#' test.py
```
