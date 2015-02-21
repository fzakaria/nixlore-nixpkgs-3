From: "Jonathan Glines" <auntieNeo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added tmuxinator (using bundlerEnv)
Date: Sat, 21 Feb 2015 04:02:46 +0000
Message-ID: <6491.patch.0e9ebcbc4dd2@nixpkgs.nixlore.dev>
In-Reply-To: <6491@nixpkgs.nixlore.dev>
References: <6491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6491/commits/0e9ebcbc4dd2a06d38270f496d1ddf1060b30d7f
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tmuxinator/Gemfile      |  3 +++
 pkgs/tools/misc/tmuxinator/Gemfile.lock | 14 +++++++++++++
 pkgs/tools/misc/tmuxinator/default.nix  | 18 +++++++++++++++++
 pkgs/tools/misc/tmuxinator/gemset.nix   | 27 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 5 files changed, 64 insertions(+)
 create mode 100644 pkgs/tools/misc/tmuxinator/Gemfile
 create mode 100644 pkgs/tools/misc/tmuxinator/Gemfile.lock
 create mode 100644 pkgs/tools/misc/tmuxinator/default.nix
 create mode 100644 pkgs/tools/misc/tmuxinator/gemset.nix

diff --git a/pkgs/tools/misc/tmuxinator/Gemfile b/pkgs/tools/misc/tmuxinator/Gemfile
new file mode 100644
index 000000000000..5fa4859adfc1
--- /dev/null
+++ b/pkgs/tools/misc/tmuxinator/Gemfile
@@ -0,0 +1,3 @@
+source "https://rubygems.org"
+
+gem 'tmuxinator'
diff --git a/pkgs/tools/misc/tmuxinator/Gemfile.lock b/pkgs/tools/misc/tmuxinator/Gemfile.lock
new file mode 100644
index 000000000000..6f05b475ff2a
--- /dev/null
+++ b/pkgs/tools/misc/tmuxinator/Gemfile.lock
@@ -0,0 +1,14 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    erubis (2.7.0)
+    thor (0.19.1)
+    tmuxinator (0.6.9)
+      erubis (~> 2.6)
+      thor (~> 0.19, >= 0.15.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  tmuxinator
diff --git a/pkgs/tools/misc/tmuxinator/default.nix b/pkgs/tools/misc/tmuxinator/default.nix
new file mode 100644
index 000000000000..96610c321673
--- /dev/null
+++ b/pkgs/tools/misc/tmuxinator/default.nix
@@ -0,0 +1,18 @@
+{ stdenv, lib, bundlerEnv, ruby }:
+
+bundlerEnv {
+  name = "tmuxinator-0.6.9";
+
+  inherit ruby;
+  gemfile = ./Gemfile;
+  lockfile = ./Gemfile.lock;
+  gemset = ./gemset.nix;
+
+  meta = with lib; {
+    description = "Manage complex tmux sessions easily";
+    homepage    = https://github.com/tmuxinator/tmuxinator;
+    license     = with licenses; mit;
+    maintainers = with maintainers; [ auntie ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/misc/tmuxinator/gemset.nix b/pkgs/tools/misc/tmuxinator/gemset.nix
new file mode 100644
index 000000000000..1b5b1605c4cc
--- /dev/null
+++ b/pkgs/tools/misc/tmuxinator/gemset.nix
@@ -0,0 +1,27 @@
+{
+  "erubis" = {
+    version = "2.7.0";
+    source = {
+      type = "gem";
+      sha256 = "1fj827xqjs91yqsydf0zmfyw9p4l2jz5yikg3mppz6d7fi8kyrb3";
+    };
+  };
+  "thor" = {
+    version = "0.19.1";
+    source = {
+      type = "gem";
+      sha256 = "08p5gx18yrbnwc6xc0mxvsfaxzgy2y9i78xq7ds0qmdm67q39y4z";
+    };
+  };
+  "tmuxinator" = {
+    version = "0.6.9";
+    source = {
+      type = "gem";
+      sha256 = "0q0ld82dznjsan7ciblfsxz59brcc16fwmvr9n3c7vdcndj8rd27";
+    };
+    dependencies = [
+      "erubis"
+      "thor"
+    ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aed64994cee0..07c11a44b361 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2725,6 +2725,8 @@ let
 
   tmux = callPackage ../tools/misc/tmux { };
 
+  tmuxinator = callPackage ../tools/misc/tmuxinator { };
+
   tmin = callPackage ../tools/security/tmin { };
 
   tmsu = callPackage ../tools/filesystems/tmsu { };
