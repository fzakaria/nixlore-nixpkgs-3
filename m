From: "Mikkel Christiansen" <mikkel@rheosystems.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] Add `mongo-tools`.
Date: Wed, 13 May 2015 21:01:49 +0000
Message-ID: <7836.patch.c539842b12d8@nixpkgs.nixlore.dev>
In-Reply-To: <7836@nixpkgs.nixlore.dev>
References: <7836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7836/commits/c539842b12d89fa078392e1ea3098dbc0f1b800f
X-GitHub-Login: mschristiansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mongodb-tools/assertions.nix  | 19 +++++++++
 pkgs/tools/misc/mongodb-tools/default.nix     | 39 +++++++++++++++++++
 pkgs/tools/misc/mongodb-tools/goconvey.nix    | 18 +++++++++
 .../tools/misc/mongodb-tools/oglematchers.nix | 16 ++++++++
 pkgs/tools/misc/mongodb-tools/openssl.nix     | 16 ++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 6 files changed, 110 insertions(+)
 create mode 100644 pkgs/tools/misc/mongodb-tools/assertions.nix
 create mode 100644 pkgs/tools/misc/mongodb-tools/default.nix
 create mode 100644 pkgs/tools/misc/mongodb-tools/goconvey.nix
 create mode 100644 pkgs/tools/misc/mongodb-tools/oglematchers.nix
 create mode 100644 pkgs/tools/misc/mongodb-tools/openssl.nix

diff --git a/pkgs/tools/misc/mongodb-tools/assertions.nix b/pkgs/tools/misc/mongodb-tools/assertions.nix
new file mode 100644
index 000000000000..37c6b349f449
--- /dev/null
+++ b/pkgs/tools/misc/mongodb-tools/assertions.nix
@@ -0,0 +1,19 @@
+{ goPackages, fetchurl, callPackage }:
+
+with goPackages;
+let
+  oglematchers = callPackage ./oglematchers.nix {};
+in
+buildGoPackage rec {
+  version = "1.4.0";
+  name = "assertions-${version}";
+  goPackagePath = "github.com/smartystreets/assertions";
+  src = fetchurl {
+    name = "${name}.tar.gz";
+    url = "https://github.com/smartystreets/assertions/archive/${version}.tar.gz";
+    sha256 = "1y2rxgj2mj4lqwhbn20ipavh7ap5py1lfpf5kmkb9d3ia2h16sz3";
+  };
+  subPackages = [ "reporting" ];
+  # goTestInputs = [ ogletest ];
+  doCheck = false;
+}
diff --git a/pkgs/tools/misc/mongodb-tools/default.nix b/pkgs/tools/misc/mongodb-tools/default.nix
new file mode 100644
index 000000000000..9e278b386e8b
--- /dev/null
+++ b/pkgs/tools/misc/mongodb-tools/default.nix
@@ -0,0 +1,39 @@
+{ lib, goPackages, fetchurl, callPackage }:
+
+with goPackages;
+
+let
+  goconvey = callPackage ./goconvey.nix {};
+  openssl  = callPackage ./openssl.nix {};
+  oglematchers = callPackage ./oglematchers.nix {};
+in
+buildGoPackage rec {
+  version = "r3.1.2";
+  name = "mongodb-tools";
+  goPackagePath = "github.com/mongodb/mongo-tools";
+
+  src = fetchurl {
+    name = "${name}.tar.gz";
+    url = "https://github.com/mongodb/mongo-tools/archive/${version}.tar.gz";
+    sha256 = "1dag8ar95jlfk6rm99y4p3dymcy2s2qnwd9jwqhw9fxr110mgf5s";
+  };
+
+  buildInputs = [ gopass go-flags crypto mgo openssl spacelog
+    oglematchers goconvey ];
+
+  subPackages = [ "mongorestore/main" ];
+  # subPackages = [ "mongorestore/main" "mongodump/main" "mongostat/main" ];
+
+  # TODO: Write a build phase that renames each subPackage to the tool
+  # name rather than main.
+
+  dontInstallSrc = true;
+
+  meta = with lib; {
+    description = "Tools for MongoDB";
+    homepage = https://github.com/mongodb/mongo-tools;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ mschristiansen ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/misc/mongodb-tools/goconvey.nix b/pkgs/tools/misc/mongodb-tools/goconvey.nix
new file mode 100644
index 000000000000..d8632dc1355b
--- /dev/null
+++ b/pkgs/tools/misc/mongodb-tools/goconvey.nix
@@ -0,0 +1,18 @@
+{ stdenv, goPackages, fetchFromGitHub, callPackage }:
+
+with goPackages;
+
+buildGoPackage rec {
+  rev = "eb2e83c1df892d2c9ad5a3c85672da30be585dfd";
+  name = "goconvey-${stdenv.lib.strings.substring 0 7 rev}";
+  goPackagePath = "github.com/smartystreets/goconvey";
+  src = fetchFromGitHub {
+    inherit rev;
+    owner = "smartystreets";
+    repo = "goconvey";
+    sha256 = "1mmdh2wwf28a9l45jqqzgp8hnll7pfwc8jfdjnw47855km0ls407";
+  };
+  propagatedBuildInputs = [ gls assertions ];
+  subPackages = [ "convey/gotest" ];
+  doCheck = false;
+}
diff --git a/pkgs/tools/misc/mongodb-tools/oglematchers.nix b/pkgs/tools/misc/mongodb-tools/oglematchers.nix
new file mode 100644
index 000000000000..51b469100714
--- /dev/null
+++ b/pkgs/tools/misc/mongodb-tools/oglematchers.nix
@@ -0,0 +1,16 @@
+{ stdenv, goPackages, fetchgit }:
+
+with goPackages;
+
+buildGoPackage rec {
+  rev = "3ecefc49db07722beca986d9bb71ddd026b133f0";
+  name = "oglematchers-${stdenv.lib.strings.substring 0 7 rev}";
+  goPackagePath = "github.com/jacobsa/oglematchers";
+  src = fetchgit {
+    inherit rev;
+    url = "https://${goPackagePath}.git";
+    sha256 = "0g97imiysd3zxz60d1s83qfyayxaa9ss9y4hpqfkvv52y12zkd27";
+  };
+  #goTestInputs = [ ogletest ];
+  doCheck = false; # infinite recursion
+}
diff --git a/pkgs/tools/misc/mongodb-tools/openssl.nix b/pkgs/tools/misc/mongodb-tools/openssl.nix
new file mode 100644
index 000000000000..e11f0ebb3502
--- /dev/null
+++ b/pkgs/tools/misc/mongodb-tools/openssl.nix
@@ -0,0 +1,16 @@
+{ stdenv, goPackages, fetchFromGitHub, pkgconfig, pkgs }:
+
+with goPackages;
+
+buildGoPackage rec {
+  rev = "4c6dbafa5ec35b3ffc6a1b1e1fe29c3eba2053ec";
+  name = "openssl-10gen-${stdenv.lib.strings.substring 0 7 rev}";
+  goPackagePath = "github.com/spacemonkeygo/openssl";
+  src = fetchFromGitHub {
+    inherit rev;
+    owner = "10gen";
+    repo = "openssl";
+    sha256 = "1033c9vgv9lf8ks0qjy0ylsmx1hizqxa6izalma8vi30np6ka6zn";
+  };
+  propagatedBuildInputs = [ spacelog pkgconfig pkgs.openssl ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 71307a32ecff..c55ef15a005f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -869,6 +869,8 @@ let
 
   mcrypt = callPackage ../tools/misc/mcrypt { };
 
+  mongodb-tools = callPackage ../tools/misc/mongodb-tools { };
+
   mstflint = callPackage ../tools/misc/mstflint { };
 
   mcelog = callPackage ../os-specific/linux/mcelog { };
