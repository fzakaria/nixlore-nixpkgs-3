From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enlightenment.efl: 1.21.1 -> 1.22.1
Date: Tue, 23 Apr 2019 19:49:48 +0000
Message-ID: <59543.c485948653@nixpkgs.nixlore.dev>
In-Reply-To: <59543@nixpkgs.nixlore.dev>
References: <59543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59543#issuecomment-485948653
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [`python-efl` git repository](https://git.enlightenment.org/bindings/python/python-efl.git/) already has fixes for that.

Updating `pythonefl` to current git revision works. @c0bw3b what do you think about doing this until a new release is done?

``` patch
modified   pkgs/development/python-modules/python-efl/default.nix
@@ -1,21 +1,22 @@
-{ stdenv, fetchurl, buildPythonPackage, pkgconfig, python, enlightenment }:
+{ stdenv, fetchgit, buildPythonPackage, pkgconfig, python, enlightenment }:
 
 # Should be bumped along with EFL!
 
 buildPythonPackage rec {
   name = "python-efl-${version}";
-  version = "1.21.0";
+  version = "2019-04-23";
 
-  src = fetchurl {
-    url = "http://download.enlightenment.org/rel/bindings/python/${name}.tar.xz";
-    sha256 = "08x2cv8hnf004c3711250wrax21ffj5y8951pvk77h98als4pq47";
+  src = fetchgit {
+    url = https://git.enlightenment.org/bindings/python/python-efl.git;
+    rev = "8ff30f9eddd4bd5b89fae96ad090f964480e4179";
+    sha256 = "1mhzs2gmwx4wc07p3pdbg6z8ja4sq4sfrj5v36frz4paj7bwk4d6";
   };
 
   nativeBuildInputs = [ pkgconfig ];
 
   buildInputs = [ enlightenment.efl ];
 
-  propagatedBuildInputs = [ python.pkgs.dbus-python ];
+  propagatedBuildInputs = [ python.pkgs.dbus-python python.pkgs.cython ];
 
   preConfigure = ''
     export NIX_CFLAGS_COMPILE="$(pkg-config --cflags efl) -I${stdenv.lib.getDev python.pkgs.dbus-python}/include/dbus-1.0 $NIX_CFLAGS_COMPILE"
```
