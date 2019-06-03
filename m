From: "Tim Digel" <tim.digel@active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] riemann-tools: 0.2.13 -> 0.2.14
Date: Mon, 03 Jun 2019 13:08:41 +0000
Message-ID: <62607.patch.3a25391edfe2@nixpkgs.nixlore.dev>
In-Reply-To: <62607@nixpkgs.nixlore.dev>
References: <62607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62607/commits/3a25391edfe21c7367e1c5dfc97d600e6c824bab
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/riemann-tools/Gemfile      |  2 +-
 pkgs/tools/misc/riemann-tools/Gemfile.lock |  9 +++++----
 pkgs/tools/misc/riemann-tools/gemset.nix   | 16 +++++++++++++---
 3 files changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/riemann-tools/Gemfile b/pkgs/tools/misc/riemann-tools/Gemfile
index ac6abd42c895..7d02d17e33b8 100644
--- a/pkgs/tools/misc/riemann-tools/Gemfile
+++ b/pkgs/tools/misc/riemann-tools/Gemfile
@@ -1,3 +1,3 @@
 source 'https://rubygems.org'
 
-gem "riemann-tools", "0.2.13"
+gem "riemann-tools", "0.2.14"
diff --git a/pkgs/tools/misc/riemann-tools/Gemfile.lock b/pkgs/tools/misc/riemann-tools/Gemfile.lock
index 65057156ad10..db55743c0467 100644
--- a/pkgs/tools/misc/riemann-tools/Gemfile.lock
+++ b/pkgs/tools/misc/riemann-tools/Gemfile.lock
@@ -4,21 +4,22 @@ GEM
     beefcake (1.0.0)
     json (1.8.6)
     mtrc (0.0.4)
+    optimist (3.0.0)
     riemann-client (0.2.6)
       beefcake (>= 0.3.5, <= 1.0.0)
       mtrc (>= 0.0.4)
       trollop (>= 1.16.2)
-    riemann-tools (0.2.13)
+    riemann-tools (0.2.14)
       json (~> 1.8)
-      riemann-client (>= 0.2.6)
-      trollop (>= 1.16.2)
+      optimist (~> 3.0, >= 3.0.0)
+      riemann-client (~> 0.2, >= 0.2.6)
     trollop (2.9.9)
 
 PLATFORMS
   ruby
 
 DEPENDENCIES
-  riemann-tools (= 0.2.13)
+  riemann-tools (= 0.2.14)
 
 BUNDLED WITH
    1.17.2
diff --git a/pkgs/tools/misc/riemann-tools/gemset.nix b/pkgs/tools/misc/riemann-tools/gemset.nix
index 450fba80b726..e775de987d67 100644
--- a/pkgs/tools/misc/riemann-tools/gemset.nix
+++ b/pkgs/tools/misc/riemann-tools/gemset.nix
@@ -29,6 +29,16 @@
     };
     version = "0.0.4";
   };
+  optimist = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "05jxrp3nbn5iilc1k7ir90mfnwc5abc9h78s5rpm3qafwqxvcj4j";
+      type = "gem";
+    };
+    version = "3.0.0";
+  };
   riemann-client = {
     dependencies = ["beefcake" "mtrc" "trollop"];
     groups = ["default"];
@@ -41,15 +51,15 @@
     version = "0.2.6";
   };
   riemann-tools = {
-    dependencies = ["json" "riemann-client" "trollop"];
+    dependencies = ["json" "optimist" "riemann-client"];
     groups = ["default"];
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0brf44cq4xz0nqhs189zlg76527bfv3jr453yc00410qdzz8fpxa";
+      sha256 = "07w9x3iw32zwpzsm9l63vn0nv1778qls1blqysr45m7l7x6n5wjx";
       type = "gem";
     };
-    version = "0.2.13";
+    version = "0.2.14";
   };
   trollop = {
     groups = ["default"];
