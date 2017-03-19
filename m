From: "neeasade" <nathanisom27@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mpvc: add maintainer
Date: Sun, 19 Mar 2017 01:17:17 +0000
Message-ID: <24037.patch.7a9a9066a4dc@nixpkgs.nixlore.dev>
In-Reply-To: <24037@nixpkgs.nixlore.dev>
References: <24037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24037/commits/7a9a9066a4dce8957b90e7bd05645750573d826d
X-GitHub-Login: neeasade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                     | 1 +
 pkgs/applications/misc/mpvc/default.nix | 7 ++++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 0c90d2cadd28..e8d6293ea97e 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -344,6 +344,7 @@
   nathan-gs = "Nathan Bijnens <nathan@nathan.gs>";
   nckx = "Tobias Geerinckx-Rice <tobias.geerinckx.rice@gmail.com>";
   ndowens = "Nathan Owens <ndowens04@gmail.com>";
+  neeasade = "Nathan Isom <nathanisom27@gmail.com>";
   nequissimus = "Tim Steinbach <tim@nequissimus.com>";
   nfjinjing = "Jinjing Wang <nfjinjing@gmail.com>";
   nhooyr = "Anmol Sethi <anmol@aubble.com>";
diff --git a/pkgs/applications/misc/mpvc/default.nix b/pkgs/applications/misc/mpvc/default.nix
index 95c86bb22f82..fffa95952622 100644
--- a/pkgs/applications/misc/mpvc/default.nix
+++ b/pkgs/applications/misc/mpvc/default.nix
@@ -19,10 +19,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ socat makeWrapper ];
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "A mpc-like control interface for mpv";
     homepage = https://github.com/wildefyr/mpvc;
-    license = stdenv.lib.licenses.mit;
-    platforms = stdenv.lib.platforms.linux;
+    license = licenses.mit;
+    maintainers = [ maintainers.neeasade ];
+    platforms = platforms.linux;
   };
 }
