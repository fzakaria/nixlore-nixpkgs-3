From: "lassulus" <lassulus@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] altcoins.dogecoin: use boost165
Date: Sat, 10 Mar 2018 01:36:42 +0000
Message-ID: <36718.patch.54572276ecfe@nixpkgs.nixlore.dev>
In-Reply-To: <36718@nixpkgs.nixlore.dev>
References: <36718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36718/commits/54572276ecfe0fc11f91b5ec0888fbe2de75da6b
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/altcoins/default.nix b/pkgs/applications/altcoins/default.nix
index 599103e71143..35fb808c6ee6 100644
--- a/pkgs/applications/altcoins/default.nix
+++ b/pkgs/applications/altcoins/default.nix
@@ -31,8 +31,8 @@ rec {
 
   dero = callPackage ./dero.nix { };
 
-  dogecoin  = callPackage ./dogecoin.nix { withGui = true; };
-  dogecoind = callPackage ./dogecoin.nix { withGui = false; };
+  dogecoin  = callPackage ./dogecoin.nix { boost = boost165; withGui = true; };
+  dogecoind = callPackage ./dogecoin.nix { boost = boost165; withGui = false; };
 
   ethsign = callPackage ./ethsign { };
 
