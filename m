From: "Roman Naumann" <namor@hemio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rake: init at 11.1.1
Date: Fri, 29 Apr 2016 13:50:34 +0000
Message-ID: <15082.patch.61c8af996f7c@nixpkgs.nixlore.dev>
In-Reply-To: <15082@nixpkgs.nixlore.dev>
References: <15082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15082/commits/61c8af996f7c9f1d604de8f4b7a013d2ad608d00
X-GitHub-Login: namore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/rake/Gemfile           |  2 ++
 .../tools/build-managers/rake/Gemfile.lock      | 13 +++++++++++++
 .../tools/build-managers/rake/default.nix       | 17 +++++++++++++++++
 .../tools/build-managers/rake/gemset.nix        |  9 +++++++++
 pkgs/top-level/all-packages.nix                 |  2 ++
 5 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/rake/Gemfile
 create mode 100644 pkgs/development/tools/build-managers/rake/Gemfile.lock
 create mode 100644 pkgs/development/tools/build-managers/rake/default.nix
 create mode 100644 pkgs/development/tools/build-managers/rake/gemset.nix

diff --git a/pkgs/development/tools/build-managers/rake/Gemfile b/pkgs/development/tools/build-managers/rake/Gemfile
new file mode 100644
index 000000000000..bd1ff6faa65c
--- /dev/null
+++ b/pkgs/development/tools/build-managers/rake/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'rake'
diff --git a/pkgs/development/tools/build-managers/rake/Gemfile.lock b/pkgs/development/tools/build-managers/rake/Gemfile.lock
new file mode 100644
index 000000000000..cbea90ab1a9a
--- /dev/null
+++ b/pkgs/development/tools/build-managers/rake/Gemfile.lock
@@ -0,0 +1,13 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    rake (11.1.1)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  rake
+
+BUNDLED WITH
+   1.10.5
diff --git a/pkgs/development/tools/build-managers/rake/default.nix b/pkgs/development/tools/build-managers/rake/default.nix
new file mode 100644
index 000000000000..3cf85b5fcb51
--- /dev/null
+++ b/pkgs/development/tools/build-managers/rake/default.nix
@@ -0,0 +1,17 @@
+{ lib, bundlerEnv, ruby }:
+
+bundlerEnv {
+  name = "rake-11.1.1";
+
+  inherit ruby;
+  gemfile = ./Gemfile;
+  lockfile = ./Gemfile.lock;
+  gemset = ./gemset.nix;
+  
+  meta = with lib; {
+    description = "A software task management and build automation tool";
+    homepage = https://github.com/ruby/rake;
+    license  = with licenses; mit;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/build-managers/rake/gemset.nix b/pkgs/development/tools/build-managers/rake/gemset.nix
new file mode 100644
index 000000000000..efea7a79dbb1
--- /dev/null
+++ b/pkgs/development/tools/build-managers/rake/gemset.nix
@@ -0,0 +1,9 @@
+{
+  "rake" = {
+    version = "11.1.1";
+    source = {
+      type = "gem";
+      sha256 = "0h8wcic2xh3lv7yvs05pqnfqb80jyl488f7136lgxmajb0s1rqhg";
+    };
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 48219c0929fc..272272381b6f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9994,6 +9994,8 @@ in
     inherit (darwin.apple_sdk.frameworks) AppKit Carbon Cocoa;
   };
 
+  rake = callPackage ../development/tools/build-managers/rake { };
+  
   redis = callPackage ../servers/nosql/redis { };
 
   redstore = callPackage ../servers/http/redstore { };
