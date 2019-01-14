From: "Johannes Rosenberger" <johannes.rosenberger@jorsn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] epson-workforce-635-nx625-series: fixed build errors
Date: Mon, 14 Jan 2019 13:45:04 +0000
Message-ID: <53942.patch.c9bfc5d86c98@nixpkgs.nixlore.dev>
In-Reply-To: <53942@nixpkgs.nixlore.dev>
References: <53942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53942/commits/c9bfc5d86c98e9232fea4c820be732a223f35a35
X-GitHub-Login: voobscout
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
