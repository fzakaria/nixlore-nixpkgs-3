From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] warsow: mark as broken on aarch64
Date: Wed, 21 Aug 2019 10:39:05 +0000
Message-ID: <67184.patch.e79212611ea8@nixpkgs.nixlore.dev>
In-Reply-To: <67184@nixpkgs.nixlore.dev>
References: <67184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67184/commits/e79212611ea8f6403b0746203dca32ddaf1210f0
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/warsow/engine.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/warsow/engine.nix b/pkgs/games/warsow/engine.nix
index 2224e39d04d8..c42aa3198259 100644
--- a/pkgs/games/warsow/engine.nix
+++ b/pkgs/games/warsow/engine.nix
@@ -48,5 +48,6 @@ in stdenv.mkDerivation (libs // rec {
     license = licenses.gpl2;
     maintainers = with maintainers; [ astsmtl abbradar ];
     platforms = platforms.linux;
+    broken = stdenv.isAarch64;
   };
 })
