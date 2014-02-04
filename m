From: "Matthew Sackman" <matthew@rabbitmq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] Add maintainer.
Date: Tue, 04 Feb 2014 14:23:50 +0000
Message-ID: <1672.patch.dc1c9bcac54b@nixpkgs.nixlore.dev>
In-Reply-To: <1672@nixpkgs.nixlore.dev>
References: <1672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1672/commits/dc1c9bcac54b0b7d7004af8ab96e7e2efc9f1617
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix              | 1 +
 pkgs/servers/serfdom/default.nix | 7 ++++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index fa0d1d81e611..2a45bee994a3 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -42,6 +42,7 @@
   matejc = "Matej Cotman <cotman.matej@gmail.com>";
   modulistic = "Pablo Costa <modulistic@gmail.com>";
   mornfall = "Petr Ročkai <me@mornfall.net>";
+  msackman = "Matthew Sackman <matthew@wellquite.org>";
   ocharles = "Oliver Charles <ollie@ocharles.org.uk>";
   offline = "Jaka Hudoklin <jakahudoklin@gmail.com>";
   orbitz = "Malcolm Matalka <mmatalka@gmail.com>";
diff --git a/pkgs/servers/serfdom/default.nix b/pkgs/servers/serfdom/default.nix
index 343060c1b813..d59cdc736e31 100644
--- a/pkgs/servers/serfdom/default.nix
+++ b/pkgs/servers/serfdom/default.nix
@@ -92,10 +92,11 @@ in
       cp bin/serf $out/bin
     '';
 
-    meta = {
+    meta = with stdenv.lib; {
       description = "Serf is a service discovery and orchestration tool that is decentralized, highly available, and fault tolerant";
       homepage = http://www.serfdom.io/;
-      license = stdenv.lib.licenses.mpl20;
-      platforms = stdenv.lib.platforms.linux;
+      license = licenses.mpl20;
+      maintainers = [ maintainers.msackman ];
+      platforms = platforms.linux;
     };
   }
