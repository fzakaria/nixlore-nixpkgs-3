From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: support adding extra packages to service PATH
Date: Sat, 06 Jan 2018 03:07:35 +0000
Message-ID: <33439.c355718765@nixpkgs.nixlore.dev>
In-Reply-To: <33439@nixpkgs.nixlore.dev>
References: <33439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33439#issuecomment-355718765
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kevlar1818 If you change shebang to `/usr/bin/env python3`, `patchShebangs` fixup output hook will change it to the actual path. I am not sure why would anyone need to use Python 2, the plugins should support Python 3 just fine.

The updated patch would look like this (not tested):

```diff
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -1,6 +1,10 @@
-{ stdenv, fetchFromGitHub, autoreconfHook, zlib, pkgconfig, libuuid }:
+{ stdenv, fetchFromGitHub, autoreconfHook, zlib, pkgconfig, libuuid, python3 }:
 
-stdenv.mkDerivation rec{
+
+let
+  # https://github.com/firehol/netdata/wiki/Installation#1-prepare-your-system
+  python = with python3.pkgs; python.withPackages [ pyyaml dnspython pymongo pymysql psycopg2 ];
+in stdenv.mkDerivation rec{
   version = "1.9.0";
   name = "netdata-${version}";
 
@@ -12,10 +16,13 @@
   };
 
   nativeBuildInputs = [ autoreconfHook pkgconfig ];
-  buildInputs = [ zlib libuuid ];
+  buildInputs = [ zlib libuuid python ];
 
   # Allow UI to load when running as non-root
-  patches = [ ./web_access.patch ];
+  patches = [
+    ./web_access.patch
+    ./python-plugins.patch
+  ];
 
   # Build will fail trying to create /var/{cache,lib,log}/netdata without this
   postPatch = ''
--- /dev/null
+++ b/pkgs/tools/system/netdata/python-plugins.patch
@@ -0,0 +1,10 @@
+--- a/plugins.d/python.d.plugin
++++ b/plugins.d/python.d.plugin
+@@ -1,6 +1,4 @@
+-#!/usr/bin/env bash
+-'''':; exec "$(command -v python || command -v python3 || command -v python2 ||
+-echo "ERROR python IS NOT AVAILABLE IN THIS SYSTEM")" "$0" "$@" # '''
++#!/usr/bin/env python3
+ 
+ # -*- coding: utf-8 -*-
+ # Description:
```
