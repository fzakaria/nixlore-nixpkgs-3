From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxidized: 0.38.0 -> 1.0.0
Date: Tue, 29 Dec 2026 09:17:56 +0000
Message-ID: <608851.patch.d504c8db7bba@nixpkgs.nixlore.dev>
In-Reply-To: <608851@nixpkgs.nixlore.dev>
References: <608851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608851/commits/d504c8db7bba09af543297a97e8ed16b75f02416
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxidized/Gemfile      |  5 +++--
 pkgs/by-name/ox/oxidized/Gemfile.lock | 18 ++++++++++++------
 pkgs/by-name/ox/oxidized/gemset.nix   | 12 +++++++-----
 3 files changed, 22 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ox/oxidized/Gemfile b/pkgs/by-name/ox/oxidized/Gemfile
index b8a3c1b4c992..3e76b9f5a8b3 100644
--- a/pkgs/by-name/ox/oxidized/Gemfile
+++ b/pkgs/by-name/ox/oxidized/Gemfile
@@ -1,7 +1,8 @@
 source 'https://rubygems.org'
 
-gem 'oxidized', '0.38.0'
+gem 'oxidized', '1.0.0'
 gem 'oxidized-web', '0.19.0'
-gem 'oxidized-script', '0.7.0'
+# Pin a revision compatible with Oxidized 1.x until a release newer than 0.7.0 is published.
+gem 'oxidized-script', git: 'https://github.com/ytti/oxidized-script.git', ref: '8b5c1ef56528aa503d9024dc3d907d7013721108'
 gem 'psych', '~> 5.0'
 gem 'net-scp', '~> 4.1'
diff --git a/pkgs/by-name/ox/oxidized/Gemfile.lock b/pkgs/by-name/ox/oxidized/Gemfile.lock
index 78b58040d9e2..628e497e7054 100644
--- a/pkgs/by-name/ox/oxidized/Gemfile.lock
+++ b/pkgs/by-name/ox/oxidized/Gemfile.lock
@@ -1,3 +1,12 @@
+GIT
+  remote: https://github.com/ytti/oxidized-script.git
+  revision: 8b5c1ef56528aa503d9024dc3d907d7013721108
+  ref: 8b5c1ef56528aa503d9024dc3d907d7013721108
+  specs:
+    oxidized-script (0.7.0)
+      oxidized (>= 1.0, < 2)
+      slop (~> 4.6)
+
 GEM
   remote: https://rubygems.org/
   specs:
@@ -28,7 +37,7 @@ GEM
     net-telnet (0.2.0)
     nio4r (2.7.5)
     openssl (4.0.2)
-    oxidized (0.38.0)
+    oxidized (1.0.0)
       asetus (~> 0.4)
       bcrypt_pbkdf (~> 1.0)
       net-ftp (~> 0.2)
@@ -41,9 +50,6 @@ GEM
       slop (~> 4.6)
       syslog (~> 0.3)
       syslog_protocol (~> 0.9)
-    oxidized-script (0.7.0)
-      oxidized (~> 0.29)
-      slop (~> 4.6)
     oxidized-web (0.19.0)
       charlock_holmes (~> 0.7)
       emk-sinatra-url-for (~> 0.2)
@@ -97,8 +103,8 @@ PLATFORMS
 
 DEPENDENCIES
   net-scp (~> 4.1)
-  oxidized (= 0.38.0)
-  oxidized-script (= 0.7.0)
+  oxidized (= 1.0.0)
+  oxidized-script!
   oxidized-web (= 0.19.0)
   psych (~> 5.0)
 
diff --git a/pkgs/by-name/ox/oxidized/gemset.nix b/pkgs/by-name/ox/oxidized/gemset.nix
index 5623f7d9db32..b2802fc256c2 100644
--- a/pkgs/by-name/ox/oxidized/gemset.nix
+++ b/pkgs/by-name/ox/oxidized/gemset.nix
@@ -229,10 +229,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qh0lgbcfc006i1qnzxydi440vsx9x1dd8w6866n95n0yxg5ph1b";
+      sha256 = "1swi0xa493ci3s6x3lg9myhmwi9mrc78j5nq2wx0b3la8iqk0y0i";
       type = "gem";
     };
-    version = "0.38.0";
+    version = "1.0.0";
   };
   oxidized-script = {
     dependencies = [
@@ -242,9 +242,11 @@
     groups = [ "default" ];
     platforms = [ ];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0734py1wb97zgjlsdd9rfw60pm0pnp02a53z0va5w5ng7sjn2zli";
-      type = "gem";
+      fetchSubmodules = false;
+      rev = "8b5c1ef56528aa503d9024dc3d907d7013721108";
+      sha256 = "0lbqm2c68l1q0hga2r6lswgry7g7rzf4dnd66sxwhg116c02l1gl";
+      type = "git";
+      url = "https://github.com/ytti/oxidized-script.git";
     };
     version = "0.7.0";
   };
