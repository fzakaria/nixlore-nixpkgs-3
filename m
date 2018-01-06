From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: support adding extra packages to service PATH
Date: Sat, 06 Jan 2018 17:48:44 +0000
Message-ID: <33439.c355763210@nixpkgs.nixlore.dev>
In-Reply-To: <33439@nixpkgs.nixlore.dev>
References: <33439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33439#issuecomment-355763210
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe something like this?

```diff
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -1,6 +1,16 @@
-{ stdenv, fetchFromGitHub, autoreconfHook, zlib, pkgconfig, libuuid }:
+{ stdenv, fetchFromGitHub, autoreconfHook, zlib, pkgconfig, libuuid, makeWrapper
+, withPython ? false, python3, withNode ? false, nodejs, withLmSensors ? false, lm_sensors }:
 
-stdenv.mkDerivation rec{
+let
+  inherit (stdenv.lib) optional optionalString;
+  # https://github.com/firehol/netdata/wiki/Installation#1-prepare-your-system
+  python = python3.withPackages (p: with p; [ pyyaml dnspython pymongo pymysql psycopg2 ]);
+  binDependencies =
+    optional withPython python
+    ++ optional withNode nodejs;
+  libDependencies =
+    optional withLmSensors lm_sensors;
+in stdenv.mkDerivation rec{
   version = "1.9.0";
   name = "netdata-${version}";
 
@@ -11,11 +21,13 @@
     sha256 = "1vy0jz5lxw63b830l9jgf1qqhp41gzapyhdr5k1gwg3zghvlg10w";
   };
 
-  nativeBuildInputs = [ autoreconfHook pkgconfig ];
+  nativeBuildInputs = [ autoreconfHook pkgconfig makeWrapper ];
   buildInputs = [ zlib libuuid ];
 
   # Allow UI to load when running as non-root
-  patches = [ ./web_access.patch ];
+  patches = [
+    ./web_access.patch
+  ];
 
   # Build will fail trying to create /var/{cache,lib,log}/netdata without this
   postPatch = ''
@@ -30,8 +42,19 @@
   # The upstream installer does prepare an empty file too
   postInstall = ''
     touch $out/etc/netdata/netdata.conf
+
   '';
 
+  postFixup = ''
+    wrapProgram $out/bin/netdata \
+      --prefix PATH : "${stdenv.lib.makeBinPath binDependencies}" \
+      --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath libDependencies}"
+  ''
+  # Remove unwanted plugins so that they cannot be accidentally enabled
+  + optionalString (!withPython) "rm -rf $out/libexec/netdata/python.d/*"
+  + optionalString (!withNode) "rm -rf $out/libexec/netdata/node.d/*"
+  + optionalString (!withLmSensors) "rm -f $out/libexec/netdata/python.d/sensors.chart.py";
+
   meta = with stdenv.lib; {
     description = "Real-time performance monitoring tool";
     homepage = http://netdata.firehol.org;
```
