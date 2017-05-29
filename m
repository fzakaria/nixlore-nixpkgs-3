From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] vagrant_libvirt: update gemset
Date: Mon, 29 May 2017 07:42:53 +0000
Message-ID: <26202.patch.79f7c225c9c8@nixpkgs.nixlore.dev>
In-Reply-To: <26202@nixpkgs.nixlore.dev>
References: <26202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26202/commits/79f7c225c9c835dc9cbd1b91edf8acfc9a482b64
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/vagrant_libvirt/Gemfile      |  1 -
 pkgs/development/tools/vagrant_libvirt/Gemfile.lock |  2 +-
 pkgs/development/tools/vagrant_libvirt/default.nix  |  1 -
 pkgs/development/tools/vagrant_libvirt/gemset.nix   |  6 +++---
 pkgs/development/tools/vagrant_libvirt/shell.nix    | 13 +++++++++++++
 5 files changed, 17 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/tools/vagrant_libvirt/shell.nix

diff --git a/pkgs/development/tools/vagrant_libvirt/Gemfile b/pkgs/development/tools/vagrant_libvirt/Gemfile
index 8a57bab497da..20e9ffc756c2 100644
--- a/pkgs/development/tools/vagrant_libvirt/Gemfile
+++ b/pkgs/development/tools/vagrant_libvirt/Gemfile
@@ -1,4 +1,3 @@
 source 'https://rubygems.org'
 
 gem 'vagrant-libvirt'
-#gem 'vagrant'
diff --git a/pkgs/development/tools/vagrant_libvirt/Gemfile.lock b/pkgs/development/tools/vagrant_libvirt/Gemfile.lock
index 1083eaa28ef8..62e62c3684f4 100644
--- a/pkgs/development/tools/vagrant_libvirt/Gemfile.lock
+++ b/pkgs/development/tools/vagrant_libvirt/Gemfile.lock
@@ -2,7 +2,7 @@ GEM
   remote: https://rubygems.org/
   specs:
     builder (3.2.3)
-    excon (0.55.0)
+    excon (0.56.0)
     fog-core (1.43.0)
       builder
       excon (~> 0.49)
diff --git a/pkgs/development/tools/vagrant_libvirt/default.nix b/pkgs/development/tools/vagrant_libvirt/default.nix
index 6d9c9527dd77..36c08850e328 100644
--- a/pkgs/development/tools/vagrant_libvirt/default.nix
+++ b/pkgs/development/tools/vagrant_libvirt/default.nix
@@ -19,7 +19,6 @@ stdenv.mkDerivation rec {
     gemfile = ./Gemfile;
     lockfile = ./Gemfile.lock;
     gemset = ./gemset.nix;
-    #gemflags = "--with-libvirt-include=${libvirt}/include --with-libvirt-lib=${libvirt}/lib";
   };
 
   #phases = [ "installPhase" ];
diff --git a/pkgs/development/tools/vagrant_libvirt/gemset.nix b/pkgs/development/tools/vagrant_libvirt/gemset.nix
index af6d76a84083..a362de6ee810 100644
--- a/pkgs/development/tools/vagrant_libvirt/gemset.nix
+++ b/pkgs/development/tools/vagrant_libvirt/gemset.nix
@@ -10,10 +10,10 @@
   excon = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "149grwcry52hi3f1xkbbx74jw5m3qcmiib13wxrk3rw5rz200kmx";
+      sha256 = "05hpyh5ik2fwr02zbhjn14avifm71mnb4ip0nz3w18lrmlqam333";
       type = "gem";
     };
-    version = "0.55.0";
+    version = "0.56.0";
   };
   fog-core = {
     source = {
@@ -103,4 +103,4 @@
     };
     version = "0.0.40";
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/development/tools/vagrant_libvirt/shell.nix b/pkgs/development/tools/vagrant_libvirt/shell.nix
new file mode 100644
index 000000000000..924e5e8b9596
--- /dev/null
+++ b/pkgs/development/tools/vagrant_libvirt/shell.nix
@@ -0,0 +1,13 @@
+# Env to update Gemfile.lock / gemset.nix
+with import <nixpkgs> {};
+stdenv.mkDerivation {
+  name = "env";
+  buildInputs = [
+    pkgconfig
+    libvirt
+    libxml2
+    zlib
+    ruby
+    bundix
+  ];
+}
