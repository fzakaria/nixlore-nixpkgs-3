From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hss: use buildRubyGem instead of bundler
Date: Sat, 20 May 2017 05:11:09 +0000
Message-ID: <25936.patch.13965b3274fe@nixpkgs.nixlore.dev>
In-Reply-To: <25936@nixpkgs.nixlore.dev>
References: <25936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25936/commits/13965b3274fe7866e5cbc4ed12cbe84251e0c4d8
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/hss/.bundle/config |  3 ---
 pkgs/tools/networking/hss/Gemfile        |  2 --
 pkgs/tools/networking/hss/Gemfile.lock   | 13 -------------
 pkgs/tools/networking/hss/default.nix    | 22 +++++++++++++++++++---
 pkgs/tools/networking/hss/gemset.nix     | 10 ----------
 5 files changed, 19 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/tools/networking/hss/.bundle/config
 delete mode 100644 pkgs/tools/networking/hss/Gemfile
 delete mode 100644 pkgs/tools/networking/hss/Gemfile.lock
 delete mode 100644 pkgs/tools/networking/hss/gemset.nix

diff --git a/pkgs/tools/networking/hss/.bundle/config b/pkgs/tools/networking/hss/.bundle/config
deleted file mode 100644
index eec801cc549e..000000000000
--- a/pkgs/tools/networking/hss/.bundle/config
+++ /dev/null
@@ -1,3 +0,0 @@
----
-BUNDLE_PATH: "/tmp/vendor/bundle"
-BUNDLE_DISABLE_SHARED_GEMS: "true"
diff --git a/pkgs/tools/networking/hss/Gemfile b/pkgs/tools/networking/hss/Gemfile
deleted file mode 100644
index a71912d93cac..000000000000
--- a/pkgs/tools/networking/hss/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'hss'
diff --git a/pkgs/tools/networking/hss/Gemfile.lock b/pkgs/tools/networking/hss/Gemfile.lock
deleted file mode 100644
index d04bd45b51d2..000000000000
--- a/pkgs/tools/networking/hss/Gemfile.lock
+++ /dev/null
@@ -1,13 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    hss (1.0.1)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  hss
-
-BUNDLED WITH
-   1.14.6
diff --git a/pkgs/tools/networking/hss/default.nix b/pkgs/tools/networking/hss/default.nix
index 9b66085d0213..cfc9986b0db8 100644
--- a/pkgs/tools/networking/hss/default.nix
+++ b/pkgs/tools/networking/hss/default.nix
@@ -1,10 +1,26 @@
-{ lib, bundlerEnv, ruby }:
+{ lib, buildRubyGem, ruby, openssh }:
 
-bundlerEnv rec {
+# Example ~/.hss.yml
+#---
+#patterns:
+#  - note: Basic test
+#    example: g -> github
+#    short: '^g$'
+#    long: 'git@github.com'
+
+buildRubyGem rec {
   name = "hss-${version}";
+  inherit ruby;
+  gemName = "hss";
   version = "1.0.1";
+  sha256 = "0hdfpxxqsh6gisn8mm0knsl1aig9fir0h2x9sirk3gr36qbz5xa4";
 
-  gemdir = ./.;
+  postInstall = ''
+   substituteInPlace $GEM_HOME/gems/${gemName}-${version}/bin/hss \
+     --replace \
+       "'ssh'" \
+       "'${openssh}/bin/ssh'"
+  '';
 
   meta = with lib; {
     description = ''
diff --git a/pkgs/tools/networking/hss/gemset.nix b/pkgs/tools/networking/hss/gemset.nix
deleted file mode 100644
index 720424fded8a..000000000000
--- a/pkgs/tools/networking/hss/gemset.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{
-  hss = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0hdfpxxqsh6gisn8mm0knsl1aig9fir0h2x9sirk3gr36qbz5xa4";
-      type = "gem";
-    };
-    version = "1.0.1";
-  };
-}
\ No newline at end of file
