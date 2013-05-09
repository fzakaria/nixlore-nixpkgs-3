From: "Tim Dysinger" <tim@dysinger.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added libcello
Date: Thu, 09 May 2013 02:12:59 +0000
Message-ID: <512.patch.d52b1931f7d2@nixpkgs.nixlore.dev>
In-Reply-To: <512@nixpkgs.nixlore.dev>
References: <512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512/commits/d52b1931f7d206679d8620121efb1bf02fbfbf0c
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcello/default.nix | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix                 |  2 ++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/libraries/libcello/default.nix

diff --git a/pkgs/development/libraries/libcello/default.nix b/pkgs/development/libraries/libcello/default.nix
new file mode 100644
index 000000000000..4a7bc56568e2
--- /dev/null
+++ b/pkgs/development/libraries/libcello/default.nix
@@ -0,0 +1,16 @@
+{stdenv, fetchurl}:
+
+stdenv.mkDerivation rec {
+  name = "libcello-0.9.2";
+
+  src = fetchurl {
+    url = "http://libcello.org/static/${name}.tar.gz";
+    sha256 = "cd82639cb9b133119fd89a77a5a505a55ea5fcc8decfc53bee0725358ec8bad0";
+  };
+
+  meta = {
+    homepage = "http://libcello.org/";
+    description = "Higher level programming in C";
+    license = "BSD";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fefc427cd9e6..50a5117c85f5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4173,6 +4173,8 @@ let
 
   libcanberra = callPackage ../development/libraries/libcanberra { };
 
+  libcello = callPackage ../development/libraries/libcello {};
+
   libcdaudio = callPackage ../development/libraries/libcdaudio { };
 
   libcddb = callPackage ../development/libraries/libcddb { };
