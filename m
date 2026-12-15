From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: 5.0.1 -> 5.0.2
Date: Tue, 15 Dec 2026 15:28:19 +0000
Message-ID: <602814.patch.bd91e2291c04@nixpkgs.nixlore.dev>
In-Reply-To: <602814@nixpkgs.nixlore.dev>
References: <602814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602814/commits/bd91e2291c04b6c10f7a035657dd6e2018eea76f
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mastodon/mastodon/releases/tag/v5.0.2
---
 pkgs/by-name/ma/mastodon/gemset.nix | 12 ++++++------
 pkgs/by-name/ma/mastodon/source.nix |  6 +++---
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ma/mastodon/gemset.nix b/pkgs/by-name/ma/mastodon/gemset.nix
index 0304047e8f6c..66e16f3db507 100644
--- a/pkgs/by-name/ma/mastodon/gemset.nix
+++ b/pkgs/by-name/ma/mastodon/gemset.nix
@@ -908,10 +908,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1djjx5332d1hdh9s782dyr0f9d4fr9rllzdcz2k0f8lz2730l2rf";
+      sha256 = "155q07qbrzxxiwa8wdzz25iifqynxdpylzq850mz188i327ln4lg";
       type = "gem";
     };
-    version = "1.11.1";
+    version = "1.11.2";
   };
   debug_inspector = {
     groups = [
@@ -1707,10 +1707,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1m8lcj26n7qchw21iaafk96mzsqj8b6kjnr455k430269jzrppc3";
+      sha256 = "1hdrwkqiw0ajligk4fkc5p9xsyy7rkcmmbm5s1n6ddiacbhsxx0x";
       type = "gem";
     };
-    version = "0.9.5";
+    version = "0.9.6";
   };
   ipaddr = {
     groups = [ "default" ];
@@ -4141,10 +4141,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0y4x5w60giq2zq1xd3zqxqd2ibq918v7lnxw4ilv7v23d2sxg4kz";
+      sha256 = "0mnq6m3ywr592b4dblks8k6wxg395lygfnirxg8zizxjzjbg5bhz";
       type = "gem";
     };
-    version = "7.0.3";
+    version = "7.0.4";
   };
   scenic = {
     dependencies = [
diff --git a/pkgs/by-name/ma/mastodon/source.nix b/pkgs/by-name/ma/mastodon/source.nix
index ab957c44110f..5e670cca250a 100644
--- a/pkgs/by-name/ma/mastodon/source.nix
+++ b/pkgs/by-name/ma/mastodon/source.nix
@@ -5,17 +5,17 @@
   patches ? [ ],
 }:
 let
-  version = "5.0.1";
+  version = "5.0.2";
 in
 applyPatches {
   src = fetchFromGitHub {
     owner = "mastodon";
     repo = "mastodon";
     rev = "v${version}";
-    hash = "sha256-sY7i6RfAziX4l3PYZlxjyGX1LC/6Bjjrvp9s4piDOrg=";
+    hash = "sha256-md7bClysSB+LuKPGi3l0s4iJD/DDIj5oMythYhe9yrg=";
     passthru = {
       inherit version;
-      yarnHash = "sha256-jyo5nad+rj9BwngAtRkbMBvxaxFoPZNYyn3L3C9UzeY=";
+      yarnHash = "sha256-XQWdnjW5aU5o6t083akD23TK/wmCJd3poSv+We4DuUI=";
       yarnMissingHashes = ./missing-hashes.json;
     };
   };
