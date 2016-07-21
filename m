From: "Christine Koppelt" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb: parametrize default.nix to prepare packaging of 1.0
Date: Thu, 21 Jul 2016 20:48:29 +0000
Message-ID: <17161.patch.ed36293c1811@nixpkgs.nixlore.dev>
In-Reply-To: <17161@nixpkgs.nixlore.dev>
References: <17161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17161/commits/ed36293c18114d9a69fa7690de56aca8b8f2cdc1
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/influxdb/default.nix | 12 +++---------
 pkgs/servers/nosql/influxdb/v0.nix      | 13 +++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +-
 3 files changed, 17 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/servers/nosql/influxdb/v0.nix

diff --git a/pkgs/servers/nosql/influxdb/default.nix b/pkgs/servers/nosql/influxdb/default.nix
index 9f119b3f1389..f0eb408cbc12 100644
--- a/pkgs/servers/nosql/influxdb/default.nix
+++ b/pkgs/servers/nosql/influxdb/default.nix
@@ -1,19 +1,13 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
+{ lib, buildGoPackage, fetchFromGitHub, src, version }:
 
 buildGoPackage rec {
   name = "influxdb-${version}";
-  version = "0.13.0";
 
   goPackagePath = "github.com/influxdata/influxdb";
 
-  src = fetchFromGitHub {
-    owner = "influxdata";
-    repo = "influxdb";
-    rev = "v${version}";
-    sha256 = "0f7af5jb1f65qnslhc7zccml1qvk6xx5naczqfsf4s1zc556fdi4";
-  };
-
   excludedPackages = "test";
+  
+  inherit src;
 
   # Generated with the `gdm2nix.rb` script and the `Godeps` file from the
   # influxdb repo root.
diff --git a/pkgs/servers/nosql/influxdb/v0.nix b/pkgs/servers/nosql/influxdb/v0.nix
new file mode 100644
index 000000000000..fca5f8ba622a
--- /dev/null
+++ b/pkgs/servers/nosql/influxdb/v0.nix
@@ -0,0 +1,13 @@
+{ lib, buildGoPackage, fetchFromGitHub }@args:
+
+import ./default.nix (args // rec {
+  
+  version = "0.13.0";
+
+  src = fetchFromGitHub {
+    owner = "influxdata";
+    repo = "influxdb";
+    rev = "v${version}";
+    sha256 = "0f7af5jb1f65qnslhc7zccml1qvk6xx5naczqfsf4s1zc556fdi4";
+  };
+}) 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14765e679590..f5a15afc32cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10342,7 +10342,7 @@ in
 
   riak = callPackage ../servers/nosql/riak/2.1.1.nix { };
 
-  influxdb = (callPackage ../servers/nosql/influxdb { }).bin // { outputs = [ "bin" ]; };
+  influxdb = (callPackage ../servers/nosql/influxdb/v0.nix { }).bin // { outputs = [ "bin" ]; };
 
   hyperdex = callPackage ../servers/nosql/hyperdex { };
 
