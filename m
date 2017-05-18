From: "Dejan Lukan" <dejan@proteansec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix the license meta info
Date: Thu, 18 May 2017 13:28:03 +0000
Message-ID: <25891.patch.f4d2379f7d68@nixpkgs.nixlore.dev>
In-Reply-To: <25891@nixpkgs.nixlore.dev>
References: <25891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25891/commits/f4d2379f7d684436b3813f85c7f8079ffd2e1b06
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/tcpreplay/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/tcpreplay/default.nix b/pkgs/tools/networking/tcpreplay/default.nix
index c64dcfa08912..46387bec48d3 100644
--- a/pkgs/tools/networking/tcpreplay/default.nix
+++ b/pkgs/tools/networking/tcpreplay/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "A suite of utilities for editing and replaying network traffic";
     homepage = http://tcpreplay.appneta.com/;
-    license = with stdenv.lib.licenses; [ bsd gpl3 ];
+    license = [ "bsd" stdenv.lib.licenses.gpl3 ];
     maintainers = with stdenv.lib.maintainers; [ eleanor ];
     platforms = stdenv.lib.platforms.linux;
   };
