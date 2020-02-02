From: "Dmitry Kudriavtsev" <dmitry@castus.tv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vvvvvv: allow redistributing make&play edition
Date: Sun, 02 Feb 2020 02:35:45 +0000
Message-ID: <79065.patch.d121fd28754d@nixpkgs.nixlore.dev>
In-Reply-To: <79065@nixpkgs.nixlore.dev>
References: <79065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79065/commits/d121fd28754d527b2699c7ac37ccf2dc76972182
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/vvvvvv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/vvvvvv/default.nix b/pkgs/games/vvvvvv/default.nix
index 9f73d3092ed8..42b8c464e7f1 100644
--- a/pkgs/games/vvvvvv/default.nix
+++ b/pkgs/games/vvvvvv/default.nix
@@ -54,7 +54,7 @@ in stdenv.mkDerivation rec {
       idea - what if you reversed gravity instead of jumping? 
     '';
     homepage = "https://thelettervsixtim.es";
-    license = licenses.unfree;
+    license = if fullGame then licenses.unfree else licenses.unfreeRedistributable;
     maintainers = [ maintainers.dkudriavtsev ];
     platforms = platforms.all;
   };
