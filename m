From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] verilator: Allow building on Darwin as well as Linux
Date: Mon, 09 Jul 2018 16:01:58 +0000
Message-ID: <43259.patch.56afc551f2b8@nixpkgs.nixlore.dev>
In-Reply-To: <43259@nixpkgs.nixlore.dev>
References: <43259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43259/commits/56afc551f2b895d2c842413cc2a0c040d1ec278b
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/verilator/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/verilator/default.nix b/pkgs/applications/science/electronics/verilator/default.nix
index 9ecc9f20ac16..6ee3f3266f8d 100644
--- a/pkgs/applications/science/electronics/verilator/default.nix
+++ b/pkgs/applications/science/electronics/verilator/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     description = "Fast and robust (System)Verilog simulator/compiler";
     homepage    = "https://www.veripool.org/wiki/verilator";
     license     = stdenv.lib.licenses.lgpl3;
-    platforms   = stdenv.lib.platforms.linux;
+    platforms   = stdenv.lib.platforms.unix;
     maintainers = with stdenv.lib.maintainers; [ thoughtpolice ];
   };
 }
