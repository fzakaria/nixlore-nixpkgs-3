From: "Zef Hemel" <zef@zef.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added httrack, website copier tool
Date: Thu, 25 Jul 2013 08:23:29 +0000
Message-ID: <779.patch.aa0ecfa5ac78@nixpkgs.nixlore.dev>
In-Reply-To: <779@nixpkgs.nixlore.dev>
References: <779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/779/commits/aa0ecfa5ac78c56c303352f1f93c8496296bf7b5
X-GitHub-Login: zefhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/httrack/default.nix | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/tools/backup/httrack/default.nix

diff --git a/pkgs/tools/backup/httrack/default.nix b/pkgs/tools/backup/httrack/default.nix
new file mode 100644
index 000000000000..ecdf40be0a5a
--- /dev/null
+++ b/pkgs/tools/backup/httrack/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, fetchurl, zlib, openssl }:
+
+stdenv.mkDerivation rec {
+  version = "3.47.21";
+  name = "httrack-${version}";
+
+  src = fetchurl {
+    url = "http://mirror.httrack.com/httrack-${version}.tar.gz";
+    sha256 = "1jqw0zx74jpi0svivvqhja3ixcrfkh9sbi9fwfw83jga27bc1sp0";
+  };
+
+  buildInputs = [ zlib openssl ];
+
+  meta = {
+    homepage = "http://www.httrack.com";
+    description = "HTTrack is a free (GPL, libre/free software) and easy-to-use offline browser utility.";
+    license = "GPL";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25af46702ed0..239ece821113 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9869,4 +9869,6 @@ let
 
   dart = callPackage ../development/interpreters/dart { };
 
+  httrack = callPackage ../tools/backup/httrack { };
+
 }; in pkgs
