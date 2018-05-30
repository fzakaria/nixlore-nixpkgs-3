From: "John Boehr" <jbboehr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] consul-ui: Don't run commands in dist through bundler
Date: Wed, 30 May 2018 00:28:33 +0000
Message-ID: <41239.patch.473f40070012@nixpkgs.nixlore.dev>
In-Reply-To: <41239@nixpkgs.nixlore.dev>
References: <41239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41239/commits/473f40070012b4d94613205889aa579fc71d5508
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/consul/ui-lock.patch       | 44 -------------------------
 pkgs/servers/consul/ui-no-bundler.patch | 17 ++++++++++
 pkgs/servers/consul/ui.nix              |  2 +-
 3 files changed, 18 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/servers/consul/ui-lock.patch
 create mode 100644 pkgs/servers/consul/ui-no-bundler.patch

diff --git a/pkgs/servers/consul/ui-lock.patch b/pkgs/servers/consul/ui-lock.patch
deleted file mode 100644
index fe88a88a4466..000000000000
--- a/pkgs/servers/consul/ui-lock.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-diff --git a/ui/Gemfile.lock b/ui/Gemfile.lock
-index 13c55051..0431ffd4 100644
---- a/ui/Gemfile.lock
-+++ b/ui/Gemfile.lock
-@@ -1,17 +1,23 @@
- GEM
-   remote: https://rubygems.org/
-   specs:
--    execjs (2.3.0)
--    json (1.8.2)
--    libv8 (3.16.14.15)
--    ref (1.0.5)
--    sass (3.4.11)
--    therubyracer (0.12.1)
--      libv8 (~> 3.16.14.0)
-+    execjs (2.7.0)
-+    ffi (1.9.23)
-+    libv8 (3.16.14.19)
-+    rb-fsevent (0.10.3)
-+    rb-inotify (0.9.10)
-+      ffi (>= 0.5.0, < 2)
-+    ref (2.0.0)
-+    sass (3.5.6)
-+      sass-listen (~> 4.0.0)
-+    sass-listen (4.0.0)
-+      rb-fsevent (~> 0.9, >= 0.9.4)
-+      rb-inotify (~> 0.9, >= 0.9.7)
-+    therubyracer (0.12.3)
-+      libv8 (~> 3.16.14.15)
-       ref
--    uglifier (2.7.0)
--      execjs (>= 0.3.0)
--      json (>= 1.8.0)
-+    uglifier (4.1.10)
-+      execjs (>= 0.3.0, < 3)
- 
- PLATFORMS
-   ruby
-@@ -21,5 +27,3 @@ DEPENDENCIES
-   therubyracer
-   uglifier
- 
--BUNDLED WITH
--   1.12.5
diff --git a/pkgs/servers/consul/ui-no-bundler.patch b/pkgs/servers/consul/ui-no-bundler.patch
new file mode 100644
index 000000000000..5707b871049b
--- /dev/null
+++ b/pkgs/servers/consul/ui-no-bundler.patch
@@ -0,0 +1,17 @@
+diff --git a/ui/scripts/dist.sh b/ui/scripts/dist.sh
+index 0ad6e28e..db340da0 100755
+--- a/ui/scripts/dist.sh
++++ b/ui/scripts/dist.sh
+@@ -15,10 +15,9 @@ DEPLOY="../pkg/web_ui"
+ rm -rf $DEPLOY
+ mkdir -p $DEPLOY
+ 
+-bundle check >/dev/null 2>&1 || bundle install
+-bundle exec sass styles/base.scss static/base.css
++sass styles/base.scss static/base.css
+ 
+-bundle exec ruby scripts/compile.rb
++ruby scripts/compile.rb
+ 
+ # Copy into deploy
+ shopt -s dotglob
diff --git a/pkgs/servers/consul/ui.nix b/pkgs/servers/consul/ui.nix
index 704e168a5882..590da43e8cf0 100644
--- a/pkgs/servers/consul/ui.nix
+++ b/pkgs/servers/consul/ui.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
 
   buildInputs = [ ruby gems zip ];
 
-  patches = [ ./ui-lock.patch ];
+  patches = [ ./ui-no-bundler.patch ];
 
   postPatch = "patchShebangs ./ui/scripts/dist.sh";
 
