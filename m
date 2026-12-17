From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: 19.5.10 -> 19.5.11
Date: Thu, 17 Dec 2026 21:08:52 +0000
Message-ID: <603929.patch.8431131a2820@nixpkgs.nixlore.dev>
In-Reply-To: <603929@nixpkgs.nixlore.dev>
References: <603929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603929/commits/8431131a28205f47fead5a145cb5c0ad46ad91a8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.gitlab.com/releases/patches/patch-release-gitlab-19-6-4-released/

(cherry picked from commit 1f9f47ba7690f69683994499cd7f134e97a9cba0)
---
 pkgs/by-name/gi/gitaly/package.nix                 |  4 ++--
 pkgs/by-name/gi/gitlab-pages/package.nix           |  4 ++--
 pkgs/by-name/gi/gitlab/data.json                   | 14 +++++++-------
 .../by-name/gi/gitlab/gitlab-workhorse/default.nix |  2 +-
 pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock        |  4 ++--
 pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix          |  4 ++--
 6 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/gi/gitaly/package.nix b/pkgs/by-name/gi/gitaly/package.nix
index be858ad61c4d..bbb089ee370e 100644
--- a/pkgs/by-name/gi/gitaly/package.nix
+++ b/pkgs/by-name/gi/gitaly/package.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  version = "19.5.10";
+  version = "19.5.11";
   package_version = "v${lib.versions.major version}";
   gitaly_package = "gitlab.com/gitlab-org/gitaly/${package_version}";
 
@@ -21,7 +21,7 @@ let
       owner = "gitlab-org";
       repo = "gitaly";
       rev = "v${version}";
-      hash = "sha256-pWhtcruUdwVJ70NCd2hFUQZWTXflag0q9erMbiTC68A=";
+      hash = "sha256-cVuBvRC6Fo+wSoAaDYkp3FzfQoKU4YVHY4jjFWa6VXk=";
     };
 
     vendorHash = "sha256-oQwSX0FZ38ahGoaPf3cEL/lkkbXictNP4ZK0AEojfjY=";
diff --git a/pkgs/by-name/gi/gitlab-pages/package.nix b/pkgs/by-name/gi/gitlab-pages/package.nix
index e833a49ff671..5f679e2e81d4 100644
--- a/pkgs/by-name/gi/gitlab-pages/package.nix
+++ b/pkgs/by-name/gi/gitlab-pages/package.nix
@@ -6,14 +6,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-pages";
-  version = "19.5.10";
+  version = "19.5.11";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-pages";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-CGkzuQpmxlf9uq6hU3ztPS8n5M93d8XDVHDjGScjEVA=";
+    hash = "sha256-afR9WLAn9ht/Kczz11e1ORNWjg2MDmykswwVNhOR840=";
   };
 
   vendorHash = "sha256-oOTts4+u+bGGldUtXofoSqUY1XjLb+TjrsIL5tDNeic=";
diff --git a/pkgs/by-name/gi/gitlab/data.json b/pkgs/by-name/gi/gitlab/data.json
index 32c5d0c03475..9b8e1563c7ec 100644
--- a/pkgs/by-name/gi/gitlab/data.json
+++ b/pkgs/by-name/gi/gitlab/data.json
@@ -1,17 +1,17 @@
 {
-  "version": "19.5.10",
-  "repo_hash": "sha256-pYtVNFZjMdYUvPfJupr4PLDWXb8NhxpFCiBCLCCw8cQ=",
+  "version": "19.5.11",
+  "repo_hash": "sha256-Hho4IrRSnM5CbJB6fApOHjhrnjkaPhaOfjotRJUrxDU=",
   "yarn_hash": "sha256-Rr5LDzycTsW/zBlk3esuzPnHeK42KcK4ZIFGY/n2bt0=",
   "frontend_islands_yarn_hash": "sha256-EvGQin+5DqqIgM36jlVkVI49WcJzVvceYnkSS9ybfcY=",
   "owner": "gitlab-org",
   "repo": "gitlab",
-  "rev": "v19.5.10-ee",
+  "rev": "v19.5.11-ee",
   "passthru": {
-    "GITALY_SERVER_VERSION": "19.5.10",
-    "GITLAB_KAS_VERSION": "19.5.10",
-    "GITLAB_PAGES_VERSION": "19.5.10",
+    "GITALY_SERVER_VERSION": "19.5.11",
+    "GITLAB_KAS_VERSION": "19.5.11",
+    "GITLAB_PAGES_VERSION": "19.5.11",
     "GITLAB_SHELL_VERSION": "14.58.0",
     "GITLAB_ELASTICSEARCH_INDEXER_VERSION": "5.14.17",
-    "GITLAB_WORKHORSE_VERSION": "19.5.10"
+    "GITLAB_WORKHORSE_VERSION": "19.5.11"
   }
 }
diff --git a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
index 2e9c133668d9..1a8eaec9aeb0 100644
--- a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
+++ b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
@@ -10,7 +10,7 @@ in
 buildGoModule (finalAttrs: {
   pname = "gitlab-workhorse";
 
-  version = "19.5.10";
+  version = "19.5.11";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
index 22726453298d..a46640e0ebdb 100644
--- a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
+++ b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
@@ -1889,7 +1889,7 @@ GEM
     pyu-ruby-sasl (0.0.3.3)
     raabro (1.4.0)
     racc (1.8.1)
-    rack (2.2.23)
+    rack (2.2.25)
     rack-attack (6.8.0)
       rack (>= 1.0, < 4)
     rack-cors (2.0.2)
@@ -3458,7 +3458,7 @@ CHECKSUMS
   pyu-ruby-sasl (0.0.3.3) sha256=5683a6bc5738db5a1bf5ceddeaf545405fb241b4184dd4f2587e679a7e9497e5
   raabro (1.4.0) sha256=d4fa9ff5172391edb92b242eed8be802d1934b1464061ae5e70d80962c5da882
   racc (1.8.1) sha256=4a7f6929691dbec8b5209a0b373bc2614882b55fc5d2e447a21aaa691303d62f
-  rack (2.2.23) sha256=a8fe9d7e07064770b8ec123663fded8a59ef7e2b6db5cda7173d45a5718ab69c
+  rack (2.2.25) sha256=a5b3cd8f2df29c36ede21aa797c21e643f06792fae7487926102e06abe6da0b8
   rack-attack (6.8.0) sha256=f2499fdebf85bcc05573a22dff57d24305ac14ec2e4156cd3c28d47cafeeecf2
   rack-cors (2.0.2) sha256=415d4e1599891760c5dc9ef0349c7fecdf94f7c6a03e75b2e7c2b54b82adda1b
   rack-oauth2 (2.2.1) sha256=c73aa87c508043e2258f02b4fb110cacba9b37d2ccf884e22487d014a120d1a5
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix b/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
index eb8b381faede..b928ef6a8c9e 100644
--- a/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
+++ b/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
@@ -7745,10 +7745,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "175ni9qsai9x2ykwvdbd5dzfyncaxpyn6dhjxjw70iq60xz9vzm8";
+      sha256 = "1f50dnz6mq02c698fx5f5xwhcgv43v19g9qswbnkd77j5n7wvcx5";
       type = "gem";
     };
-    version = "2.2.23";
+    version = "2.2.25";
   };
   rack-attack = {
     dependencies = [ "rack" ];
