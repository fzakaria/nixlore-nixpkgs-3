From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite{,-analyzer}: 3.28.0 -> 3.29.0
Date: Fri, 26 Jul 2019 04:32:08 +0000
Message-ID: <65402.patch.0af5307d5cf2@nixpkgs.nixlore.dev>
In-Reply-To: <65402@nixpkgs.nixlore.dev>
References: <65402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65402/commits/0af5307d5cf22268a6fe3238da777f693551b261
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.sqlite.org/releaselog/3_29_0.html
---
 pkgs/development/libraries/sqlite/analyzer.nix |  6 +++---
 pkgs/development/libraries/sqlite/default.nix  | 11 +++++++----
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/sqlite/analyzer.nix b/pkgs/development/libraries/sqlite/analyzer.nix
index f0390486b10e..c9ede0cc81a7 100644
--- a/pkgs/development/libraries/sqlite/analyzer.nix
+++ b/pkgs/development/libraries/sqlite/analyzer.nix
@@ -5,12 +5,12 @@ let
 in
 
 stdenv.mkDerivation rec {
-  name = "sqlite-analyzer-${version}";
-  version = "3.28.0";
+  pname = "sqlite-analyzer";
+  version = "3.29.0";
 
   src = assert version == sqlite.version; fetchurl {
     url = "https://sqlite.org/2019/sqlite-src-${archiveVersion version}.zip";
-    sha256 = "15v57b113bpgcshfsx5jw93szar3da94rr03i053xhl15la7jllh";
+    sha256 = "05w89ja0h1qbcb13z0b4hmwp1p8ywy9z73yscskrr5jfa2bkslx1";
   };
 
   nativeBuildInputs = [ unzip ];
diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index ea1c38ea476b..e772d9445511 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -9,13 +9,13 @@ let
 in
 
 stdenv.mkDerivation rec {
-  name = "sqlite-${version}";
-  version = "3.28.0";
+  pname = "sqlite";
+  version = "3.29.0";
 
   # NB! Make sure to update analyzer.nix src (in the same directory).
   src = fetchurl {
-    url = "https://sqlite.org/2019/sqlite-autoconf-${archiveVersion version}.tar.gz";
-    sha256 = "1hxpi45crbqp6lacl7z611lna02k956m9bsy2bjzrbb2y23546yn";
+    url = "https://sqlite.org/2019/${pname}-autoconf-${archiveVersion version}.tar.gz";
+    sha256 = "0nzx39459j7b71l577ckvbfx5ygvzwqwp0d98iclrc5ma0liwz4f";
   };
 
   outputs = [ "bin" "dev" "out" ];
@@ -41,6 +41,9 @@ stdenv.mkDerivation rec {
     "-DSQLITE_SECURE_DELETE"
     "-DSQLITE_MAX_VARIABLE_NUMBER=250000"
     "-DSQLITE_MAX_EXPR_DEPTH=10000"
+    # Release notes for 3.29.0 say this is recommended
+    # https://www.sqlite.org/compile.html#rcmd
+    "-DSQLITE_DQS=0"
   ];
 
   # Test for features which may not be available at compile time
