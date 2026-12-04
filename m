From: "Christian Harke" <christian@harke.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] linuxPackages.hid-fanatecff: remove `mainProgram`
Date: Fri, 04 Dec 2026 23:24:02 +0000
Message-ID: <597714.patch.ad771205188b@nixpkgs.nixlore.dev>
In-Reply-To: <597714@nixpkgs.nixlore.dev>
References: <597714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597714/commits/ad771205188b90dbc2d50926acbab35e4ea625b5
X-GitHub-Login: rake5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mainProgram` referenced a program that does not exist.
---
 pkgs/os-specific/linux/hid-fanatecff/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
index adfaa6f52ba2..494e43f33c9a 100644
--- a/pkgs/os-specific/linux/hid-fanatecff/default.nix
+++ b/pkgs/os-specific/linux/hid-fanatecff/default.nix
@@ -59,7 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ rake5k ];
     platforms = lib.platforms.linux;
-    mainProgram = "hid-fanatecff";
     broken = lib.versionOlder kernel.version "6.1";
   };
 })
