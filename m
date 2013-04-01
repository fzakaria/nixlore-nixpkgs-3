From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] shntool metadata: license, maintainer, platform
Date: Mon, 01 Apr 2013 04:47:28 +0000
Message-ID: <432.patch.4a9c724377cf@nixpkgs.nixlore.dev>
In-Reply-To: <432@nixpkgs.nixlore.dev>
References: <432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432/commits/4a9c724377cf5ea5fc8dab9af351cc2def02aa1a
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/shntool/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/shntool/default.nix b/pkgs/applications/audio/shntool/default.nix
index 68fb8bfb1423..476f1a3bd637 100644
--- a/pkgs/applications/audio/shntool/default.nix
+++ b/pkgs/applications/audio/shntool/default.nix
@@ -14,7 +14,8 @@ stdenv.mkDerivation rec {
   meta = {
     description = "multi-purpose WAVE data processing and reporting utility";
     homepage = http://www.etree.org/shnutils/shntool/;
-    license = "GPLv2+";
-    platforms = with stdenv.lib.platforms; linux;
+    license = stdenv.lib.licenses.gpl2Plus;
+    platforms = stdenv.lib.platforms.all
+    maintainers = with stdenv.lib.maintainers; [ jcumming ];
   };
 }
