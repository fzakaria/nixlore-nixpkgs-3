From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] perl: Add support for cross-compilation via perl-cross
Date: Sat, 28 Oct 2017 00:06:56 +0000
Message-ID: <30882.patch.a29caea76350@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/a29caea76350c2d6b844bd1d1c889a59756a2b41
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/perl-cross/default.nix       | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 +-
 2 files changed, 61 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/interpreters/perl-cross/default.nix

diff --git a/pkgs/development/interpreters/perl-cross/default.nix b/pkgs/development/interpreters/perl-cross/default.nix
new file mode 100644
index 000000000000..33380cc7f084
--- /dev/null
+++ b/pkgs/development/interpreters/perl-cross/default.nix
@@ -0,0 +1,56 @@
+{ lib, stdenv, buildPackages, fetchurl }:
+
+let common = {perlVersion, perlSha256}:
+  stdenv.mkDerivation rec {
+    name = "perl-cross";
+    version = perlVersion;
+    crossVersion = "1.1.7";
+
+    srcs = [
+      (fetchurl {
+        url = "mirror://cpan/src/5.0/perl-${perlVersion}.tar.gz";
+        sha256 = perlSha256;
+      })
+
+      (fetchurl {
+        url = "https://github.com/arsv/perl-cross/releases/download/${crossVersion}/${name}-${crossVersion}.tar.gz";
+        sha256 = "0ps1x7wxi3b52igywhx4d6xyr26s87aqdjvkgsnjgxdmcvbyk75p";
+      })
+    ];
+    sourceRoot = "perl-${perlVersion}";
+
+    nativeBuildInputs = [ buildPackages.stdenv.cc ];
+
+    postUnpack = "cp -R perl-cross-${crossVersion}/* perl-${perlVersion}";
+
+    configurePlatforms = [ "build" "host" "target" ];
+
+    enableParallelBuilding = false;
+
+    meta = {
+      homepage = https://arsv.github.io/perl-cross;
+      description = "Cross-compilation standard implementation of the Perl 5 programmming language";
+      maintainers = [ ];
+      platforms = lib.platforms.all;
+    };
+  };
+
+in rec {
+
+  perl = perl524;
+
+  perl522 = common {
+    perlVersion = "5.22.2";
+    perlSha256 = "1yk1xn4wmnrf2ph02j28khqarpyr24qwysjzkjnjv7vh5dygb7ms";
+  };
+
+  perl524 = common {
+    perlVersion = "5.24.2";
+    perlSha256 = "1x4yj814a79lcarwb3ab6bbcb36hvb5n4ph4zg3yb0nabsjfi6v0";
+  };
+
+  perl526 = common {
+    perlVersion = "5.26.2";
+    perlSha256 = "1p81wwvr5jb81m41d07kfywk5gvbk0axdrnvhc2aghcdbr4alqz7";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d0da0fce474..37c3e667637e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6988,7 +6988,11 @@ with pkgs;
 
   octopus = callPackage ../applications/science/chemistry/octopus { openblas=openblasCompat; };
 
-  inherit (callPackages ../development/interpreters/perl {}) perl perl522 perl524 perl526;
+  inherit (
+    if stdenv.buildPlatform == stdenv.hostPlatform
+    then (callPackages ../development/interpreters/perl {})
+    else (callPackages ../development/interpreters/perl-cross {})
+  ) perl perl522 perl524 perl526;
 
   pachyderm = callPackage ../applications/networking/cluster/pachyderm { };
 
