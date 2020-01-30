From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/29] mastodon: 3.2.0 -> 3.2.2
Date: Thu, 30 Jan 2020 05:17:47 +0000
Message-ID: <78810.patch.f2d7b9496b4d@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810/commits/f2d7b9496b4d604497eabf5733525cb59033e28a
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mastodon/gemset.nix    | 23 -----------------------
 pkgs/servers/mastodon/package.json  |  2 +-
 pkgs/servers/mastodon/source.nix    |  4 ++--
 pkgs/servers/mastodon/version.nix   |  2 +-
 pkgs/servers/mastodon/version.patch |  2 +-
 5 files changed, 5 insertions(+), 28 deletions(-)

diff --git a/pkgs/servers/mastodon/gemset.nix b/pkgs/servers/mastodon/gemset.nix
index d14b7c8f7109..ff2ae03e2f5d 100644
--- a/pkgs/servers/mastodon/gemset.nix
+++ b/pkgs/servers/mastodon/gemset.nix
@@ -966,17 +966,6 @@
     };
     version = "0.4.2";
   };
-  goldfinger = {
-    dependencies = ["addressable" "http" "nokogiri" "oj"];
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "101ijr0gh6jnjliddvgvmnjz8zr5iyf18bxj8g4h4583fcwcyls4";
-      type = "gem";
-    };
-    version = "2.1.1";
-  };
   hamlit = {
     dependencies = ["temple" "thor" "tilt"];
     groups = ["default"];
@@ -1136,18 +1125,6 @@
     };
     version = "2.1.1";
   };
-  "http_parser.rb" = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      fetchSubmodules = true;
-      rev = "54b17ba8c7d8d20a16dfc65d1775241833219cf2";
-      sha256 = "16ihplh821kjbck9kjvqr780qsx9wi9vyc6kpmydj44r2pq76v59";
-      type = "git";
-      url = "https://github.com/tmm1/http_parser.rb";
-    };
-    version = "0.6.1";
-  };
   httplog = {
     dependencies = ["rack" "rainbow"];
     groups = ["default"];
diff --git a/pkgs/servers/mastodon/package.json b/pkgs/servers/mastodon/package.json
index 796f15706b28..bd773d182643 100644
--- a/pkgs/servers/mastodon/package.json
+++ b/pkgs/servers/mastodon/package.json
@@ -1,5 +1,5 @@
 {
-  "version": "3.2.0",
+  "version": "3.2.2",
   "name": "@tootsuite/mastodon",
   "license": "AGPL-3.0-or-later",
   "engines": {
diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
index fb4b03f903e6..25e07297a401 100644
--- a/pkgs/servers/mastodon/source.nix
+++ b/pkgs/servers/mastodon/source.nix
@@ -2,8 +2,8 @@
 { fetchgit, applyPatches }: let
   src = fetchgit {
     url = "https://github.com/tootsuite/mastodon.git";
-    rev = "v3.2.0";
-    sha256 = "1z3asi42ddiy00db6xs2lbjcsf10fbz0z088g2jak9yfcnahj4si";
+    rev = "v3.2.2";
+    sha256 = "0k9fh2xq2bkwd33i6dy6n1jbkyda5lzvlnfaqmf8j1qq9fslz36k";
   };
 in applyPatches {
   inherit src;
diff --git a/pkgs/servers/mastodon/version.nix b/pkgs/servers/mastodon/version.nix
index 65640ccbfb07..6de0cb6680d2 100644
--- a/pkgs/servers/mastodon/version.nix
+++ b/pkgs/servers/mastodon/version.nix
@@ -1 +1 @@
-"3.2.0"
+"3.2.2"
diff --git a/pkgs/servers/mastodon/version.patch b/pkgs/servers/mastodon/version.patch
index f128ea191d9c..6747ee354780 100644
--- a/pkgs/servers/mastodon/version.patch
+++ b/pkgs/servers/mastodon/version.patch
@@ -3,7 +3,7 @@ diff -Naur --label a/package.json --label b/package.json a/package.json b/packag
 +++ b/package.json
 @@ -1,4 +1,5 @@
  {
-+  "version": "3.2.0",
++  "version": "3.2.2",
    "name": "@tootsuite/mastodon",
    "license": "AGPL-3.0-or-later",
    "engines": {
