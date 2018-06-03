From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] libbladerf: disable `fortify` hardening
Date: Sun, 03 Jun 2018 21:50:22 +0000
Message-ID: <41431.patch.312d2897cd99@nixpkgs.nixlore.dev>
In-Reply-To: <41431@nixpkgs.nixlore.dev>
References: <41431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41431/commits/312d2897cd99483d3162f937eca50aa5b079648e
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libbladeRF/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libbladeRF/default.nix b/pkgs/development/libraries/libbladeRF/default.nix
index 5ccfb0d1b26f..1597765aaa9c 100644
--- a/pkgs/development/libraries/libbladeRF/default.nix
+++ b/pkgs/development/libraries/libbladeRF/default.nix
@@ -30,8 +30,10 @@ stdenv.mkDerivation rec {
     "-DBUILD_DOCUMENTATION=ON"
   ];
 
+  hardeningDisable = [ "fortify" ];
+
   meta = with stdenv.lib; {
-    homepage = https://www.nuand.com/;
+    homepage = https://nuand.com/libbladeRF-doc;
     description = "Supporting library of the BladeRF SDR opensource hardware";
     license = licenses.lgpl21;
     maintainers = with maintainers; [ funfunctor ];
