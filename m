From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spectral: disable darwin support
Date: Fri, 22 Mar 2019 09:15:35 +0000
Message-ID: <58119.patch.bb2b48c61095@nixpkgs.nixlore.dev>
In-Reply-To: <58119@nixpkgs.nixlore.dev>
References: <58119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58119/commits/bb2b48c610951c1cd203d37169dd4db68044a000
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build started to fail since the update to 2019-03-03.
---
 .../networking/instant-messengers/spectral/default.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/spectral/default.nix b/pkgs/applications/networking/instant-messengers/spectral/default.nix
index aff3cf82dc9b..884bf415a11b 100644
--- a/pkgs/applications/networking/instant-messengers/spectral/default.nix
+++ b/pkgs/applications/networking/instant-messengers/spectral/default.nix
@@ -43,7 +43,7 @@ in stdenv.mkDerivation rec {
     description = "A glossy client for Matrix, written in QtQuick Controls 2 and C++";
     homepage = https://gitlab.com/b0/spectral;
     license = licenses.gpl3;
-    platforms = with platforms; linux ++ darwin;
+    platforms = with platforms; linux;
     maintainers = with maintainers; [ dtzWill ];
   };
 }
