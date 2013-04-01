From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cuetools metadata: license, maintainer, platforms
Date: Mon, 01 Apr 2013 04:46:34 +0000
Message-ID: <431.patch.4527d677cc14@nixpkgs.nixlore.dev>
In-Reply-To: <431@nixpkgs.nixlore.dev>
References: <431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431/commits/4527d677cc1430ff1cfef6e01459d8f2a2873cc3
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/cd-dvd/cuetools/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/cd-dvd/cuetools/default.nix b/pkgs/tools/cd-dvd/cuetools/default.nix
index fd58e3ea6e27..7de503adc074 100644
--- a/pkgs/tools/cd-dvd/cuetools/default.nix
+++ b/pkgs/tools/cd-dvd/cuetools/default.nix
@@ -13,7 +13,10 @@ stdenv.mkDerivation {
   buildInputs = [ automake autoconf flex bison ]; 
 
   meta = {
-    description = "cue and toc file parsers and utilities";
+    description = "cd/dvd cue and toc file parsers and utilities";
     homepage = https://github.com/svend/cuetools;
+    platforms = stdenv.lib.platforms.all;
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = with stdenv.lib.maintainers; [ jcumming ];
   };
 }
