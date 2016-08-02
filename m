From: "Kyle McKean" <mckean.kylej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] reckon: csv to ledger command line application
Date: Tue, 02 Aug 2016 14:56:49 +0000
Message-ID: <17453.patch.b25b19801bce@nixpkgs.nixlore.dev>
In-Reply-To: <17453@nixpkgs.nixlore.dev>
References: <17453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17453/commits/b25b19801bce2fe6a390b3194de2561d30f276ea
X-GitHub-Login: aljce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/reckon/Gemfile      |  2 ++
 pkgs/tools/text/reckon/Gemfile.lock | 21 +++++++++++++++++++++
 pkgs/tools/text/reckon/default.nix  | 16 ++++++++++++++++
 pkgs/tools/text/reckon/gemset.nix   | 12 ++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 5 files changed, 53 insertions(+)
 create mode 100644 pkgs/tools/text/reckon/Gemfile
 create mode 100644 pkgs/tools/text/reckon/Gemfile.lock
 create mode 100644 pkgs/tools/text/reckon/default.nix
 create mode 100644 pkgs/tools/text/reckon/gemset.nix

diff --git a/pkgs/tools/text/reckon/Gemfile b/pkgs/tools/text/reckon/Gemfile
new file mode 100644
index 000000000000..70804234aa1e
--- /dev/null
+++ b/pkgs/tools/text/reckon/Gemfile
@@ -0,0 +1,2 @@
+source "https://rubygems.org"
+gem 'reckon'
diff --git a/pkgs/tools/text/reckon/Gemfile.lock b/pkgs/tools/text/reckon/Gemfile.lock
new file mode 100644
index 000000000000..0ede7e2a2564
--- /dev/null
+++ b/pkgs/tools/text/reckon/Gemfile.lock
@@ -0,0 +1,21 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    chronic (0.10.2)
+    fastercsv (1.5.5)
+    highline (1.7.8)
+    reckon (0.4.4)
+      chronic (>= 0.3.0)
+      fastercsv (>= 1.5.1)
+      highline (>= 1.5.2)
+      terminal-table (>= 1.4.2)
+    terminal-table (1.6.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  reckon
+
+BUNDLED WITH
+   1.12.5
diff --git a/pkgs/tools/text/reckon/default.nix b/pkgs/tools/text/reckon/default.nix
new file mode 100644
index 000000000000..f25820842332
--- /dev/null
+++ b/pkgs/tools/text/reckon/default.nix
@@ -0,0 +1,16 @@
+{ lib, bundlerEnv, ruby }:
+
+bundlerEnv {
+  name = "reckon";
+  inherit ruby;
+  gemfile = ./Gemfile;
+  lockfile = ./Gemfile.lock;
+  gemset = ./gemset.nix;
+ 
+  meta = with lib; {
+    description = "Flexibly import bank account CSV files into Ledger for command line accounting";
+    license = licenses.mit;
+    maintainers = "mckean.kylej@gmail.com";
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/text/reckon/gemset.nix b/pkgs/tools/text/reckon/gemset.nix
new file mode 100644
index 000000000000..eccfb0c718cc
--- /dev/null
+++ b/pkgs/tools/text/reckon/gemset.nix
@@ -0,0 +1,12 @@
+{
+  chronic = {
+  };
+  fastercsv = {
+  };
+  highline = {
+  };
+  reckon = {
+  };
+  terminal-table = {
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7010c15db98e..341a07be4eb2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3309,6 +3309,8 @@ in
 
   replace = callPackage ../tools/text/replace { };
 
+  reckon = callPackage ../tools/text/reckon { };
+
   reposurgeon = callPackage ../applications/version-management/reposurgeon { };
 
   reptyr = callPackage ../os-specific/linux/reptyr {};
