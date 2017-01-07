From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Move smail license into lib/licenses.nix
Date: Sat, 07 Jan 2017 17:53:34 +0000
Message-ID: <21739.patch.bf7e099f04c2@nixpkgs.nixlore.dev>
In-Reply-To: <21739@nixpkgs.nixlore.dev>
References: <21739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21739/commits/bf7e099f04c29b31b790c62ca4534d7b52faa825
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                        | 6 ++++++
 pkgs/tools/misc/debianutils/default.nix | 5 -----
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index b62f4f0a5bb3..e5784ce22022 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -449,6 +449,12 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
     fullName = "Sleepycat License";
   };
 
+  smail = {
+    shortName = "smail";
+    fullName = "SMAIL General Public License";
+    url = http://metadata.ftp-master.debian.org/changelogs/main/d/debianutils/debianutils_4.8.1_copyright;
+  };
+
   tcltk = spdx {
     spdxId = "TCL";
     fullName = "TCL/TK License";
diff --git a/pkgs/tools/misc/debianutils/default.nix b/pkgs/tools/misc/debianutils/default.nix
index 4a63a5b58b59..e22539827886 100644
--- a/pkgs/tools/misc/debianutils/default.nix
+++ b/pkgs/tools/misc/debianutils/default.nix
@@ -4,11 +4,6 @@ let
   checksums = {
     "4.8.1" = "09phylg8ih1crgxjadkdb8idbpj9ap62a7cbh8qdx2gyvh5mqf9c";
   };
-  smail = {
-    shortName = "smail";
-    fullName = "SMAIL General Public License";
-    url = http://metadata.ftp-master.debian.org/changelogs/main/d/debianutils/debianutils_4.8.1_copyright;
-  };
 in stdenv.mkDerivation rec {
   version = "4.8.1";
   name = "debianutils-${version}";
