From: "Andrew Miloradovsky" <miloradovsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dale: do not exclude platforms explicitly
Date: Wed, 17 May 2017 14:40:11 +0000
Message-ID: <25858.patch.9bb76995eb29@nixpkgs.nixlore.dev>
In-Reply-To: <25858@nixpkgs.nixlore.dev>
References: <25858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25858/commits/9bb76995eb29c4a6bc1f04223daf43d5448037c0
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/mawled/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/mawled/default.nix b/pkgs/applications/window-managers/mawled/default.nix
index 5f8f2f2f89d9..0e994d19d8ef 100644
--- a/pkgs/applications/window-managers/mawled/default.nix
+++ b/pkgs/applications/window-managers/mawled/default.nix
@@ -29,7 +29,6 @@ in stdenv.mkDerivation {
     homepage = "https://github.com/tomhrr/mawled";
     license = licenses.bsd3;
     maintainers = with maintainers; [ amiloradovsky ];
-    platforms = with platforms; [ "i686-linux" "x86_64-linux" ];
-    # The Dale port is currently present only on these platforms
+    platforms = platforms.all;
   };
 }
