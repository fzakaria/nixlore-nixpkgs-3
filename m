From: "Parnell Springmeyer" <parnell@awakenetworks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: Make `perl-bindings` an overridable derivation
Date: Fri, 09 Mar 2018 19:22:11 +0000
Message-ID: <36684.patch.caa71243ffae@nixpkgs.nixlore.dev>
In-Reply-To: <36684@nixpkgs.nixlore.dev>
References: <36684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36684/commits/caa71243ffae5290f07e67c0d96c1944198c9040
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change moves the `perl-bindings` derivation to its own file that
can be trivially imported and instantiated with
`callPackage`. Furthermore, `callPackage` uses `makeOverridable` which
makes it trivial to override the derivation-producing function's
intake arguments that `callPackage` fills in automatically for us.

The motivation for this change is the difficulty in overriding the
`nix` or `nixUnstable` derivations due to the fact that
`perl-bindings` is added to the _result_ of the
derivation (understandably so, adding it to the derivation would mean
a circular dependency!)

This means that when we wish to override, say, `nixUnstable` we also
have to extract `perl-bindings` from the old derivation but we're
immediately struck by a problem: the `perl-bindings` derivation is
produced by a function bound within a let-binding and defined without
`makeOverridable`! So we would have to, very painfully, manually
replace the instances of the `nix` dependency within the derivation
using the _new and overridden_ `nixUnstable` derivation.

Using `callPackage` in this way is both idiomatic to `nixpkgs` and
fixes this problem because it is now trivial to extract
`perl-bindings` from the old nix derivation, override the arguments
for `perl-bindings` to provide a `nix` argument that is the _new_ nix
derivation, and re-inject it into the result of the _new_ nix
derivation.

This change has harmed no hashes:

```shell
$ git checkout master
$ nix-instantiate --attr nix ./default.nix
/nix/store/j1mcknwhd12shfm668yic7spnwv5y7rh-nix-2.0.drv
```

... and the `nix` derivation from this branch has the same hash:

```shell
$ git checkout parnell/overridable-perl-bindings
$ nix-instantiate --attr nix ./default.nix
/nix/store/j1mcknwhd12shfm668yic7spnwv5y7rh-nix-2.0.drv
```
---
 pkgs/tools/package-management/nix/default.nix | 35 +++++--------------
 .../package-management/nix/perl-bindings.nix  | 24 +++++++++++++
 2 files changed, 33 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/tools/package-management/nix/perl-bindings.nix

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index a768ff848021..836bf7361662 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -1,5 +1,5 @@
-{ lib, stdenv, fetchurl, fetchFromGitHub, perl, curl, bzip2, sqlite, openssl ? null, xz
-, pkgconfig, boehmgc, perlPackages, libsodium, aws-sdk-cpp, brotli
+{ lib, stdenv, callPackage, fetchurl, fetchFromGitHub, perl, curl, bzip2, sqlite
+, openssl ? null, xz, pkgconfig, boehmgc, perlPackages, libsodium, aws-sdk-cpp, brotli
 , autoreconfHook, autoconf-archive, bison, flex, libxml2, libxslt, docbook5, docbook5_xsl
 , libseccomp, busybox-sandbox-shell
 , hostPlatform, buildPlatform
@@ -91,28 +91,7 @@ let
     passthru = { inherit fromGit; };
   };
 
-  perl-bindings = { nix }: stdenv.mkDerivation {
-    name = "nix-perl-" + nix.version;
-
-    inherit (nix) src;
-
-    postUnpack = "sourceRoot=$sourceRoot/perl";
-
-    nativeBuildInputs =
-      [ perl pkgconfig curl nix libsodium ]
-      ++ lib.optionals nix.fromGit [ autoreconfHook autoconf-archive ];
-
-    configureFlags =
-      [ "--with-dbi=${perlPackages.DBI}/${perl.libPrefix}"
-        "--with-dbd-sqlite=${perlPackages.DBDSQLite}/${perl.libPrefix}"
-      ];
-
-    preConfigure = "export NIX_STATE_DIR=$TMPDIR";
-
-    preBuild = "unset NIX_INDENT_MAKE";
-  };
-
-in rec {
+  perl-bindings = callPackage ./perl-bindings.nix { nix = nixStable; };
 
   nix = nixStable;
 
@@ -122,7 +101,7 @@ in rec {
       url = "http://nixos.org/releases/nix/${name}/${name}.tar.xz";
       sha256 = "0ca5782fc37d62238d13a620a7b4bff6a200bab1bd63003709249a776162357c";
     };
-  }) // { perl-bindings = nixStable; };
+  }) // { inherit perl-bindings; };
 
   nixStable = (common rec {
     name = "nix-2.0";
@@ -130,9 +109,13 @@ in rec {
       url = "http://nixos.org/releases/nix/${name}/${name}.tar.xz";
       sha256 = "7024d327314bf92c1d3e6cccd944929828a44b24093954036bfb0115a92f5a14";
     };
-  }) // { perl-bindings = perl-bindings { nix = nixStable; }; };
+  }) // { inherit perl-bindings; };
 
   nixUnstable = nix;
+
+in {
+
+  inherit nix nix1 nixStable nixUnstable;
 /*
   nixUnstable = (lib.lowPrio (common rec {
     name = "nix-2.0${suffix}";
diff --git a/pkgs/tools/package-management/nix/perl-bindings.nix b/pkgs/tools/package-management/nix/perl-bindings.nix
new file mode 100644
index 000000000000..de7138c7e83e
--- /dev/null
+++ b/pkgs/tools/package-management/nix/perl-bindings.nix
@@ -0,0 +1,24 @@
+{ stdenv, lib, nix, perl, pkgconfig, curl, libsodium
+, autoreconfHook, autoconf-archive, perlPackages
+}:
+
+stdenv.mkDerivation {
+  name = "nix-perl-" + nix.version;
+
+  inherit (nix) src;
+
+  postUnpack = "sourceRoot=$sourceRoot/perl";
+
+  nativeBuildInputs =
+    [ perl pkgconfig curl nix libsodium ]
+    ++ lib.optionals nix.fromGit [ autoreconfHook autoconf-archive ];
+
+  configureFlags =
+  [ "--with-dbi=${perlPackages.DBI}/${perl.libPrefix}"
+    "--with-dbd-sqlite=${perlPackages.DBDSQLite}/${perl.libPrefix}"
+  ];
+
+  preConfigure = "export NIX_STATE_DIR=$TMPDIR";
+
+  preBuild = "unset NIX_INDENT_MAKE";
+}
