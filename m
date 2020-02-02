From: "Dmitry Kudriavtsev" <dmitry@castus.tv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] vvvvvv: allow redistributing make&play edition
Date: Sun, 02 Feb 2020 03:28:34 +0000
Message-ID: <79068.patch.76669836c9fc@nixpkgs.nixlore.dev>
In-Reply-To: <79068@nixpkgs.nixlore.dev>
References: <79068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79068/commits/76669836c9fc954d31c31379c9730ace15a7c114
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
