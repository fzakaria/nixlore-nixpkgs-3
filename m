From: =?utf-8?q?Raquel_Garc=C3=ADa_Bautista?= <raquel.garcia.bautista@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Fix turtl-server meta after reading contributing guidelines
Date: Thu, 15 Nov 2018 16:20:44 +0000
Message-ID: <50409.patch.b73224d7febf@nixpkgs.nixlore.dev>
In-Reply-To: <50409@nixpkgs.nixlore.dev>
References: <50409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50409/commits/b73224d7febf4373423059ba7f94d4495eb0dd64
X-GitHub-Login: raquelgb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       | 10 ++++++++++
 pkgs/servers/turtl-server/default.nix |  4 ++--
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6c57edb074bb..75cc8bd3791c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3507,6 +3507,11 @@
     github = "alyssais";
     name = "Alyssa Ross";
   };
+  rafaelgg = {
+    email = "rafael.garcia.gallego@mail.com";
+    github = "rafaelgg";
+    name = "Rafael Garcia";
+  };
   ragge = {
     email = "r.dahlen@gmail.com";
     github = "ragnard";
@@ -3522,6 +3527,11 @@
     github = "ramkromberg";
     name = "Ram Kromberg";
   };
+  raquelgb = {
+    email = "rachgb@mail.com";
+    github = "raquelgb";
+    name = "Raquel Garcia";
+  };
   rardiol = {
     email = "ricardo.ardissone@gmail.com";
     github = "rardiol";
diff --git a/pkgs/servers/turtl-server/default.nix b/pkgs/servers/turtl-server/default.nix
index ea59e82fdd1a..371d3865da50 100644
--- a/pkgs/servers/turtl-server/default.nix
+++ b/pkgs/servers/turtl-server/default.nix
@@ -59,10 +59,10 @@ in stdenv.mkDerivation {
   '';
 
   meta = with stdenv.lib; {
-    description = "Turl notebook server";
+    description = "Turtl notebook server";
     license = licenses.agpl3;
     homepage = https://github.com/turtl/server;
-    maintainer = [];
+    maintainer = [ maintainers.raquelgb maintainers.rafaelgg ];
     platforms = platforms.linux;
   };
 }
