From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tcpreplay: use bsd3 license from lib.licenses
Date: Thu, 18 May 2017 13:28:04 +0000
Message-ID: <25891.patch.ec788e01567a@nixpkgs.nixlore.dev>
In-Reply-To: <25891@nixpkgs.nixlore.dev>
References: <25891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25891/commits/ec788e01567a14904471fd5f4edf43a293b90114
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/tcpreplay/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/tcpreplay/default.nix b/pkgs/tools/networking/tcpreplay/default.nix
index 46387bec48d3..236faa067ade 100644
--- a/pkgs/tools/networking/tcpreplay/default.nix
+++ b/pkgs/tools/networking/tcpreplay/default.nix
@@ -21,11 +21,11 @@ stdenv.mkDerivation rec {
     "--with-tcpdump=${tcpdump}/bin"
   ];
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "A suite of utilities for editing and replaying network traffic";
     homepage = http://tcpreplay.appneta.com/;
-    license = [ "bsd" stdenv.lib.licenses.gpl3 ];
-    maintainers = with stdenv.lib.maintainers; [ eleanor ];
-    platforms = stdenv.lib.platforms.linux;
+    license = with licenses; [ bsd3 gpl3 ];
+    maintainers = with maintainers; [ eleanor ];
+    platforms = platforms.linux;
   };
 }
