From: "Katharina Fey" <kookie@spacekookie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] void: fixing license and changing test setup
Date: Mon, 07 Jan 2019 18:20:52 +0000
Message-ID: <53588.patch.66fe6f10fc79@nixpkgs.nixlore.dev>
In-Reply-To: <53588@nixpkgs.nixlore.dev>
References: <53588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53588/commits/66fe6f10fc79bd431ec38f64c7fe98af96f16944
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/void/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/void/default.nix b/pkgs/tools/misc/void/default.nix
index 32747ccbf440..cba897431511 100644
--- a/pkgs/tools/misc/void/default.nix
+++ b/pkgs/tools/misc/void/default.nix
@@ -12,14 +12,14 @@ rustPlatform.buildRustPackage rec {
   };
 
   # The tests are long-running and not that useful
-  checkPhase = null;
+  doCheck = false;
 
   cargoSha256 = "1rq947s82icl7gdkjynjwz426bpmd96dip2dv2y7p8rg7yz29x0m";
 
   meta = with stdenv.lib; {
     description = "Terminal-based personal organizer";
     homepage = https://github.com/spacejam/void;
-    license = licenses.mit;
+    license = licenses.gpl3;
     maintainers = with maintainers; [ spacekookie ];
     platforms = platforms.all;
   };
