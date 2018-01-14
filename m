From: "Leon Schuermann" <leon.git@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] woof: add maintainer
Date: Sun, 14 Jan 2018 16:52:57 +0000
Message-ID: <33861.patch.587fd5eaaee7@nixpkgs.nixlore.dev>
In-Reply-To: <33861@nixpkgs.nixlore.dev>
References: <33861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33861/commits/587fd5eaaee7a3010dce22a960a12020bcf74c6a
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix              | 1 +
 pkgs/tools/misc/woof/default.nix | 3 ++-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index d335f7f3b938..a7e4aacb58b3 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -383,6 +383,7 @@
   lovek323 = "Jason O'Conal <jason@oconal.id.au>";
   lowfatcomputing = "Andreas Wagner <andreas.wagner@lowfatcomputing.org>";
   lsix = "Lancelot SIX <lsix@lancelotsix.com>";
+  lschuermann = "Leon Schuermann <leon.git@is.currently.online>";
   ltavard = "Laure Tavard <laure.tavard@univ-grenoble-alpes.fr>";
   lucas8 = "Luc Chabassier <luc.linux@mailoo.org>";
   ludo = "Ludovic Courtès <ludo@gnu.org>";
diff --git a/pkgs/tools/misc/woof/default.nix b/pkgs/tools/misc/woof/default.nix
index 6c8b775eda16..29bbddf15725 100644
--- a/pkgs/tools/misc/woof/default.nix
+++ b/pkgs/tools/misc/woof/default.nix
@@ -21,11 +21,12 @@ stdenv.mkDerivation rec {
       chmod +x $out/bin/woof
     '';
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = http://www.home.unix-ag.org/simon/woof.html;
     description = "Web Offer One File - Command-line utility to easily exchange files over a local network";
     license = stdenv.lib.licenses.gpl2Plus;
     platforms = stdenv.lib.platforms.unix;
+    maintainers = with maintainers; [ lschuermann ];
   };
 }
 
