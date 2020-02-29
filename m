From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libfido2: linux build only
Date: Sat, 29 Feb 2020 13:07:20 +0000
Message-ID: <81368.patch.7f3cf25977bc@nixpkgs.nixlore.dev>
In-Reply-To: <81368@nixpkgs.nixlore.dev>
References: <81368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81368/commits/7f3cf25977bca1d9663f5c279d0c514e5a96ba2b
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 852d2bcfd402d0076bbe7f6d1ed62ed6763c2a23)
---
 pkgs/development/libraries/libfido2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libfido2/default.nix b/pkgs/development/libraries/libfido2/default.nix
index a0f44a332205..9736f0b15332 100644
--- a/pkgs/development/libraries/libfido2/default.nix
+++ b/pkgs/development/libraries/libfido2/default.nix
@@ -20,6 +20,6 @@ stdenv.mkDerivation rec {
     homepage = https://github.com/Yubico/libfido2;
     license = licenses.bsd2;
     maintainers = with maintainers; [ dtzWill ];
-
+    platforms = platforms.linux;
   };
 }
