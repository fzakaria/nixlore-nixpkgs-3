From: "Johannes Rosenberger" <johannes.rosenberger@jorsn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] epson-workforce-635-nx625-series: fixed build errors
Date: Sat, 20 Oct 2018 15:00:11 +0000
Message-ID: <48752.patch.238e9530f95d@nixpkgs.nixlore.dev>
In-Reply-To: <48752@nixpkgs.nixlore.dev>
References: <48752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48752/commits/238e9530f95d49fbf1d36c04ea9a0c519d6dd618
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

variables `maintainers` and `licenses` were invisible, leading to build
errors; fixed this.
---
 .../misc/drivers/epson-workforce-635-nx625-series/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/drivers/epson-workforce-635-nx625-series/default.nix b/pkgs/misc/drivers/epson-workforce-635-nx625-series/default.nix
index 654cb5537751..9b21645c0179 100644
--- a/pkgs/misc/drivers/epson-workforce-635-nx625-series/default.nix
+++ b/pkgs/misc/drivers/epson-workforce-635-nx625-series/default.nix
@@ -91,8 +91,8 @@ in stdenv.mkDerivation rec {
         };
     '';
     downloadPage = https://download.ebz.epson.net/dsc/du/02/DriverDownloadInfo.do?LG2=EN&CN2=&DSCMI=16857&DSCCHK=4334d3487503d7f916ccf5d58071b05b7687294f;
-    license = with licenses; [ lgpl21 epson ];
-    maintainers = [ maintainers.jorsn ];
+    license = with lib.licenses; [ lgpl21 epson ];
+    maintainers = [ lib.maintainers.jorsn ];
     platforms = [ "x86_64-linux" "i686-linux" ];
   };
 }
