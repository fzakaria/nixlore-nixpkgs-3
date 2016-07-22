From: "Christine Koppelt" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/51] influxdb: parametrize default.nix to prepare packaging of 1.0 (#17161)
Date: Fri, 22 Jul 2016 12:49:48 +0000
Message-ID: <17172.patch.27c0250d8df0@nixpkgs.nixlore.dev>
In-Reply-To: <17172@nixpkgs.nixlore.dev>
References: <17172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17172/commits/27c0250d8df01c638a906ba5ae29ce598349466a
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
index d3aad36aa5c9..e2f3b800db2d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10369,7 +10369,7 @@ in
 
   riak = callPackage ../servers/nosql/riak/2.1.1.nix { };
 
-  influxdb = (callPackage ../servers/nosql/influxdb { }).bin // { outputs = [ "bin" ]; };
+  influxdb = (callPackage ../servers/nosql/influxdb/v0.nix { }).bin // { outputs = [ "bin" ]; };
 
   hyperdex = callPackage ../servers/nosql/hyperdex { };
 
