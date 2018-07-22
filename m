From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] travis-conditions: init at 1.0.2
Date: Sun, 22 Jul 2018 22:00:26 +0000
Message-ID: <43986.patch.eb8c99b2fc3f@nixpkgs.nixlore.dev>
In-Reply-To: <43986@nixpkgs.nixlore.dev>
References: <43986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43986/commits/eb8c99b2fc3fe8f640da0740bd3b5a96115de1f1
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/travis-conditions/Gemfile      |  2 ++
 .../tools/misc/travis-conditions/Gemfile.lock | 15 +++++++++++++++
 .../tools/misc/travis-conditions/default.nix  | 14 ++++++++++++++
 .../tools/misc/travis-conditions/gemset.nix   | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 5 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/tools/misc/travis-conditions/Gemfile
 create mode 100644 pkgs/development/tools/misc/travis-conditions/Gemfile.lock
 create mode 100644 pkgs/development/tools/misc/travis-conditions/default.nix
 create mode 100644 pkgs/development/tools/misc/travis-conditions/gemset.nix

diff --git a/pkgs/development/tools/misc/travis-conditions/Gemfile b/pkgs/development/tools/misc/travis-conditions/Gemfile
new file mode 100644
index 000000000000..63efae05f121
--- /dev/null
+++ b/pkgs/development/tools/misc/travis-conditions/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'travis-conditions'
diff --git a/pkgs/development/tools/misc/travis-conditions/Gemfile.lock b/pkgs/development/tools/misc/travis-conditions/Gemfile.lock
new file mode 100644
index 000000000000..01992de69dd0
--- /dev/null
+++ b/pkgs/development/tools/misc/travis-conditions/Gemfile.lock
@@ -0,0 +1,15 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    parslet (1.8.2)
+    travis-conditions (1.0.2)
+      parslet (~> 1.8)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  travis-conditions
+
+BUNDLED WITH
+   1.16.2
diff --git a/pkgs/development/tools/misc/travis-conditions/default.nix b/pkgs/development/tools/misc/travis-conditions/default.nix
new file mode 100644
index 000000000000..0f960b70a7e8
--- /dev/null
+++ b/pkgs/development/tools/misc/travis-conditions/default.nix
@@ -0,0 +1,14 @@
+{ lib, bundlerApp }:
+
+bundlerApp rec {
+  pname = "travis-conditions";
+  gemdir = ./.;
+  exes = [ pname ];
+
+  meta = with lib; {
+    description = "Boolean language for conditional builds, stages, jobs";
+    homepage    = https://github.com/travis-ci/travis-conditions;
+    license     = licenses.mit;
+    maintainers = with maintainers; [ dtzWill ];
+  };
+}
diff --git a/pkgs/development/tools/misc/travis-conditions/gemset.nix b/pkgs/development/tools/misc/travis-conditions/gemset.nix
new file mode 100644
index 000000000000..07f3930d3dad
--- /dev/null
+++ b/pkgs/development/tools/misc/travis-conditions/gemset.nix
@@ -0,0 +1,19 @@
+{
+  parslet = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "12nrzfwjphjlakb9pmpj70hgjwgzvnr8i1zfzddifgyd44vspl88";
+      type = "gem";
+    };
+    version = "1.8.2";
+  };
+  travis-conditions = {
+    dependencies = ["parslet"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0ks0vncgavf9hyn60lrp1xh8w49dmy8c78zklcw18hfm86a41wbw";
+      type = "gem";
+    };
+    version = "1.0.2";
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f73feb213271..2fd0a2fa1b07 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8592,6 +8592,8 @@ with pkgs;
 
   travis = callPackage ../development/tools/misc/travis { };
 
+  travis-conditions = callPackage ../development/tools/misc/travis-conditions { };
+
   tweak = callPackage ../applications/editors/tweak { };
 
   uhd = callPackage ../development/tools/misc/uhd { };
