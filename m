From: "Matthew Pickering" <matthewtpickering@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Tighten platform on spdlib
Date: Tue, 21 Aug 2018 21:15:26 +0000
Message-ID: <45446.patch.428b9150c23b@nixpkgs.nixlore.dev>
In-Reply-To: <45446@nixpkgs.nixlore.dev>
References: <45446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45446/commits/428b9150c23b9c0bb373560625a3e77c5b40b06d
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/spdlib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/spdlib/default.nix b/pkgs/development/libraries/spdlib/default.nix
index 25a6ef3df8c5..93cce185eddc 100644
--- a/pkgs/development/libraries/spdlib/default.nix
+++ b/pkgs/development/libraries/spdlib/default.nix
@@ -33,6 +33,6 @@ stdenv.mkDerivation rec {
     homepage = http://www.spdlib.org/;
     license = stdenv.lib.licenses.gpl3;
     maintainers = [ stdenv.lib.maintainers.mpickering ];
-    platforms = with stdenv.lib.platforms; unix;
+    platforms = with stdenv.lib.platforms; x86;
   };
 }
