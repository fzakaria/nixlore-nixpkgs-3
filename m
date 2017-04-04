From: "Michal Rus" <m@michalrus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sqlint: init at 0.1.4
Date: Tue, 04 Apr 2017 18:01:57 +0000
Message-ID: <24631.patch.6e0c4e09f337@nixpkgs.nixlore.dev>
In-Reply-To: <24631@nixpkgs.nixlore.dev>
References: <24631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24631/commits/6e0c4e09f337ca07de64333cff87824eaa27f405
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/sqlint/Gemfile      |  2 ++
 pkgs/development/tools/sqlint/Gemfile.lock | 17 ++++++++++++++
 pkgs/development/tools/sqlint/default.nix  | 16 +++++++++++++
 pkgs/development/tools/sqlint/gemset.nix   | 26 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 5 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/tools/sqlint/Gemfile
 create mode 100644 pkgs/development/tools/sqlint/Gemfile.lock
 create mode 100644 pkgs/development/tools/sqlint/default.nix
 create mode 100644 pkgs/development/tools/sqlint/gemset.nix

diff --git a/pkgs/development/tools/sqlint/Gemfile b/pkgs/development/tools/sqlint/Gemfile
new file mode 100644
index 000000000000..7f045baeaa01
--- /dev/null
+++ b/pkgs/development/tools/sqlint/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'sqlint'
diff --git a/pkgs/development/tools/sqlint/Gemfile.lock b/pkgs/development/tools/sqlint/Gemfile.lock
new file mode 100644
index 000000000000..7f7a9042ff7c
--- /dev/null
+++ b/pkgs/development/tools/sqlint/Gemfile.lock
@@ -0,0 +1,17 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    json (1.8.6)
+    pg_query (0.9.2)
+      json (~> 1.8)
+    sqlint (0.1.4)
+      pg_query (~> 0.9.1)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  sqlint
+
+BUNDLED WITH
+   1.14.4
diff --git a/pkgs/development/tools/sqlint/default.nix b/pkgs/development/tools/sqlint/default.nix
new file mode 100644
index 000000000000..206a01b97f02
--- /dev/null
+++ b/pkgs/development/tools/sqlint/default.nix
@@ -0,0 +1,16 @@
+{ lib, bundlerEnv, ruby }:
+
+bundlerEnv rec {
+  name = "sqlint-${version}";
+  version = (import ./gemset.nix).sqlint.version;
+
+  inherit ruby;
+  gemdir = ./.;
+
+  meta = with lib; {
+    description = "Simple SQL linter";
+    homepage    = https://github.com/purcell/sqlint;
+    license     = licenses.mit;
+    platforms   = ruby.meta.platforms;
+  };
+}
diff --git a/pkgs/development/tools/sqlint/gemset.nix b/pkgs/development/tools/sqlint/gemset.nix
new file mode 100644
index 000000000000..cbf098082500
--- /dev/null
+++ b/pkgs/development/tools/sqlint/gemset.nix
@@ -0,0 +1,26 @@
+{
+  json = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0qmj7fypgb9vag723w1a49qihxrcf5shzars106ynw2zk352gbv5";
+      type = "gem";
+    };
+    version = "1.8.6";
+  };
+  pg_query = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1mfpbda10scs5sidcc4wvs4k9mn8mjvr0cd3vanbzgvjmh0da7bc";
+      type = "gem";
+    };
+    version = "0.9.2";
+  };
+  sqlint = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0p9sm2r8jcgk88cgacwxgnxpv4bx4145ill99v0khd2wybvgcwzm";
+      type = "gem";
+    };
+    version = "0.1.4";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f1287a35767..2a9c07f9d7c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9808,6 +9808,8 @@ with pkgs;
 
   stxxl = callPackage ../development/libraries/stxxl { parallel = true; };
 
+  sqlint = callPackage ../development/tools/sqlint { };
+
   sqlite = lowPrio (callPackage ../development/libraries/sqlite { });
 
   sqlite3_analyzer = lowPrio (callPackage ../development/libraries/sqlite/sqlite3_analyzer.nix { });
