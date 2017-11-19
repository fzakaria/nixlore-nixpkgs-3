From: "Raymond Gauthier" <jraygauthier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcat: Init at 0.6.2
Date: Sun, 19 Nov 2017 03:56:19 +0000
Message-ID: <31813.patch.d816188fdf0c@nixpkgs.nixlore.dev>
In-Reply-To: <31813@nixpkgs.nixlore.dev>
References: <31813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31813/commits/d816188fdf0cabf8029979d76c703a0fbf15e6cc
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/bcat/Gemfile      |  2 ++
 pkgs/tools/text/bcat/Gemfile.lock | 15 +++++++++++++++
 pkgs/tools/text/bcat/default.nix  | 15 +++++++++++++++
 pkgs/tools/text/bcat/gemset.nix   | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 5 files changed, 53 insertions(+)
 create mode 100644 pkgs/tools/text/bcat/Gemfile
 create mode 100644 pkgs/tools/text/bcat/Gemfile.lock
 create mode 100644 pkgs/tools/text/bcat/default.nix
 create mode 100644 pkgs/tools/text/bcat/gemset.nix

diff --git a/pkgs/tools/text/bcat/Gemfile b/pkgs/tools/text/bcat/Gemfile
new file mode 100644
index 000000000000..f389866324dc
--- /dev/null
+++ b/pkgs/tools/text/bcat/Gemfile
@@ -0,0 +1,2 @@
+source 'http://rubygems.org'
+gem 'bcat'
diff --git a/pkgs/tools/text/bcat/Gemfile.lock b/pkgs/tools/text/bcat/Gemfile.lock
new file mode 100644
index 000000000000..c39ebc279109
--- /dev/null
+++ b/pkgs/tools/text/bcat/Gemfile.lock
@@ -0,0 +1,15 @@
+GEM
+  remote: http://rubygems.org/
+  specs:
+    bcat (0.6.2)
+      rack (~> 1.0)
+    rack (1.6.8)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  bcat
+
+BUNDLED WITH
+   1.15.4
diff --git a/pkgs/tools/text/bcat/default.nix b/pkgs/tools/text/bcat/default.nix
new file mode 100644
index 000000000000..72fb8aa8e2ee
--- /dev/null
+++ b/pkgs/tools/text/bcat/default.nix
@@ -0,0 +1,15 @@
+{ lib, bundlerApp }:
+
+bundlerApp {
+  pname = "bcat";
+  gemdir = ./.;
+  exes = [ "bcat" "btee" "a2h" ];
+
+  meta = with lib; {
+    description = "Pipe to browser utility";
+    homepage    = http://rtomayko.github.com/bcat/;
+    license     = licenses.mit;
+    maintainers = [ maintainers.jraygauthier ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/text/bcat/gemset.nix b/pkgs/tools/text/bcat/gemset.nix
new file mode 100644
index 000000000000..0654e35399d9
--- /dev/null
+++ b/pkgs/tools/text/bcat/gemset.nix
@@ -0,0 +1,19 @@
+{
+  bcat = {
+    dependencies = ["rack"];
+    source = {
+      remotes = ["http://rubygems.org"];
+      sha256 = "0w2wwlngcs7f4lmvifixrb89bjkw2lx8z0nn72w360hz394ic651";
+      type = "gem";
+    };
+    version = "0.6.2";
+  };
+  rack = {
+    source = {
+      remotes = ["http://rubygems.org"];
+      sha256 = "19m7aixb2ri7p1n0iqaqx8ldi97xdhvbxijbyrrcdcl6fv5prqza";
+      type = "gem";
+    };
+    version = "1.6.8";
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f5b2dc79ce65..e64ef488c250 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -709,6 +709,8 @@ with pkgs;
 
   bdf2psf = callPackage ../tools/misc/bdf2psf { };
 
+  bcat = callPackage ../tools/text/bcat {};
+
   bcache-tools = callPackage ../tools/filesystems/bcache-tools { };
 
   bchunk = callPackage ../tools/cd-dvd/bchunk { };
