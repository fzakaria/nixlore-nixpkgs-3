From: "Tomasz Kontusz" <tomasz.kontusz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add platforms and maintainers to d-feet.
Date: Sun, 05 Jan 2014 23:05:41 +0000
Message-ID: <1462.patch.fc55c71fb804@nixpkgs.nixlore.dev>
In-Reply-To: <1462@nixpkgs.nixlore.dev>
References: <1462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1462/commits/fc55c71fb8048bed7a4a8ba4f51d8e4690e46669
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                            | 1 +
 pkgs/development/tools/misc/d-feet/default.nix | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 285197e381df..9f8406259780 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -31,6 +31,7 @@
   iyzsong = "Song Wenwu <iyzsong@gmail.com>";
   jcumming = "Jack Cummings <jack@mudshark.org>";
   kkallio = "Karn Kallio <tierpluspluslists@gmail.com>";
+  ktosiek = "Tomasz Kontusz <tomasz.kontusz@gmail.com>";
   lovek323 = "Jason O'Conal <jason@oconal.id.au>";
   ludo = "Ludovic Courtès <ludo@gnu.org>";
   marcweber = "Marc Weber <marco-oweber@gmx.de>";
diff --git a/pkgs/development/tools/misc/d-feet/default.nix b/pkgs/development/tools/misc/d-feet/default.nix
index b6a7920c5ba8..d4847afc786b 100644
--- a/pkgs/development/tools/misc/d-feet/default.nix
+++ b/pkgs/development/tools/misc/d-feet/default.nix
@@ -39,5 +39,7 @@ stdenv.mkDerivation rec {
     '';
 
     homepage = https://wiki.gnome.org/action/show/Apps/DFeet;
+    platforms = stdenv.lib.platforms.all;
+    maintainers = with stdenv.lib.maintainers; [ ktosiek ];
   };
 }
