From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Inital Commit for lolcat
Date: Wed, 27 May 2015 11:04:41 +0000
Message-ID: <8015.patch.9ca6c80fe904@nixpkgs.nixlore.dev>
In-Reply-To: <8015@nixpkgs.nixlore.dev>
References: <8015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8015/commits/9ca6c80fe90410b0efb20c3ba3bce84f9dd4d6a3
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lolcat/Gemfile      |  2 ++
 pkgs/tools/misc/lolcat/Gemfile.lock | 14 ++++++++++++++
 pkgs/tools/misc/lolcat/default.nix  | 17 +++++++++++++++++
 pkgs/tools/misc/lolcat/gemset.nix   | 27 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 5 files changed, 62 insertions(+)
 create mode 100644 pkgs/tools/misc/lolcat/Gemfile
 create mode 100644 pkgs/tools/misc/lolcat/Gemfile.lock
 create mode 100644 pkgs/tools/misc/lolcat/default.nix
 create mode 100644 pkgs/tools/misc/lolcat/gemset.nix

diff --git a/pkgs/tools/misc/lolcat/Gemfile b/pkgs/tools/misc/lolcat/Gemfile
new file mode 100644
index 000000000000..7a36599497ae
--- /dev/null
+++ b/pkgs/tools/misc/lolcat/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'lolcat'
diff --git a/pkgs/tools/misc/lolcat/Gemfile.lock b/pkgs/tools/misc/lolcat/Gemfile.lock
new file mode 100644
index 000000000000..c3d2ac1847fb
--- /dev/null
+++ b/pkgs/tools/misc/lolcat/Gemfile.lock
@@ -0,0 +1,14 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    lolcat (42.1.0)
+      paint (~> 0.8.3)
+      trollop (~> 1.16.2)
+    paint (0.8.7)
+    trollop (1.16.2)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  lolcat
diff --git a/pkgs/tools/misc/lolcat/default.nix b/pkgs/tools/misc/lolcat/default.nix
new file mode 100644
index 000000000000..0e6eacd0e363
--- /dev/null
+++ b/pkgs/tools/misc/lolcat/default.nix
@@ -0,0 +1,17 @@
+{ stdenv, lib, bundlerEnv, ruby }:
+
+bundlerEnv {
+  name = "lolcat-42.1.0";
+
+  inherit ruby;
+  gemfile = ./Gemfile;
+  lockfile = ./Gemfile.lock;
+  gemset = ./gemset.nix;
+
+  meta = with lib; {
+    description = "Colorful 'cat'";
+    homepage    = https://github.com/busyloop/lolcat;
+    license     = stdenv.lib.licenses.wtfpl;
+    maintainers = with stdenv.lib.maintainers; [ ikervagyok ];
+  };
+}
diff --git a/pkgs/tools/misc/lolcat/gemset.nix b/pkgs/tools/misc/lolcat/gemset.nix
new file mode 100644
index 000000000000..85acf7767a81
--- /dev/null
+++ b/pkgs/tools/misc/lolcat/gemset.nix
@@ -0,0 +1,27 @@
+{
+  "lolcat" = {
+    version = "42.1.0";
+    source = {
+      type = "gem";
+      sha256 = "1jp0g7k958dg709dm1qs7nr8dmi4vlgvmcvqcr1zhk8ygx89rwgc";
+    };
+    dependencies = [
+      "paint"
+      "trollop"
+    ];
+  };
+  "paint" = {
+    version = "0.8.7";
+    source = {
+      type = "gem";
+      sha256 = "0nl1x0190d44bfczlxdy16gxsvm95y14kxv3k9n92h9ap2zvdyd8";
+    };
+  };
+  "trollop" = {
+    version = "1.16.2";
+    source = {
+      type = "gem";
+      sha256 = "0frrp90dw266h3kf9g925dppir9l7p8jxknw6dn5nz6fa6c4g5lg";
+    };
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c488a1f99858..98c26fb92307 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1764,6 +1764,8 @@ let
 
   iasl = callPackage ../development/compilers/iasl { };
 
+  lolcat = callPackage ../tools/misc/lolcat {};
+
   icecast = callPackage ../servers/icecast { };
 
   darkice = callPackage ../tools/audio/darkice { };
