From: "Vladimir Still" <xstill@fi.muni.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sqliteodbc: Add expression (v0.995).
Date: Sat, 26 Oct 2013 21:19:51 +0000
Message-ID: <1122.patch.fbf5df7ad4f2@nixpkgs.nixlore.dev>
In-Reply-To: <1122@nixpkgs.nixlore.dev>
References: <1122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1122/commits/fbf5df7ad4f231b0991aba508f5fab4a5df9b8d9
X-GitHub-Login: vlstill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/sqliteodbc/default.nix          | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/libraries/sqliteodbc/default.nix

diff --git a/pkgs/development/libraries/sqliteodbc/default.nix b/pkgs/development/libraries/sqliteodbc/default.nix
new file mode 100644
index 000000000000..1281e4a5f53a
--- /dev/null
+++ b/pkgs/development/libraries/sqliteodbc/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl, sqlite, unixODBC }:
+
+let version = "0.995";
+in
+stdenv.mkDerivation ({
+  name = "sqliteodbc-${version}";
+
+  src = fetchurl {
+    url = "http://www.ch-werner.de/sqliteodbc/sqliteodbc-${version}.tar.gz";
+    sha256 = "1r97fw6xy5w2f8c0ii7blfqfi6salvd3k8wnxpx9wqc1gxk8jnyy";
+  };
+
+  buildInputs = [ sqlite unixODBC ];
+
+  configureFlags = "--with-sqlite3=${sqlite} --with-odbc=${unixODBC}";
+
+  # sqliteodbc does not create lib directory in make and install libraries
+  # directly to prefix if it is missing
+  preInstall = ''
+      mkdir -p $out/lib
+  '';
+
+  meta = {
+    homepage = http://www.ch-werner.de/sqliteodbc/;
+    description = "ODBC driver for SQLite";
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = with stdenv.lib.maintainers; [ vlstill ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 54e7359722a5..f6e41fc4af71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5625,6 +5625,8 @@ let
     inherit readline ncurses;
   });
 
+  sqliteodbc = lowPrio (callPackage ../development/libraries/sqliteodbc { });
+
   stfl = callPackage ../development/libraries/stfl {
     stdenv = if stdenv.isDarwin
       then overrideGCC stdenv gccApple
