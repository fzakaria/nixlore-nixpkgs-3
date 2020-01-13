From: =?utf-8?q?Lio=E6=9D=8E=E6=AC=A7?= <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allow building on Darwin
Date: Mon, 13 Jan 2020 03:21:48 +0000
Message-ID: <77593.patch.f2ad25337385@nixpkgs.nixlore.dev>
In-Reply-To: <77593@nixpkgs.nixlore.dev>
References: <77593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77593/commits/f2ad2533738564e55d51b6d0e4b6066f177ff4be
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This derivation appears to work fine on Darwin.
---
 pkgs/tools/networking/axel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/axel/default.nix b/pkgs/tools/networking/axel/default.nix
index 1fa43e5849e2..a9ddd9a8b682 100644
--- a/pkgs/tools/networking/axel/default.nix
+++ b/pkgs/tools/networking/axel/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     description = "Console downloading program with some features for parallel connections for faster downloading";
     homepage = "https://github.com/axel-download-accelerator/axel";
     maintainers = with maintainers; [ pSub ];
-    platforms = with platforms; linux;
+    platforms = with platforms; unix;
     license = licenses.gpl2;
   };
 }
