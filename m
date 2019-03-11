From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] musly: fix platforms
Date: Mon, 11 Mar 2019 14:08:05 +0000
Message-ID: <57389.patch.e3521e9d8fc5@nixpkgs.nixlore.dev>
In-Reply-To: <57389@nixpkgs.nixlore.dev>
References: <57389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57389/commits/e3521e9d8fc539742d66bae48914f47ca160975d
X-GitHub-Login: ggPeti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: ggPeti <ggpeti@gmail.com>
---
 pkgs/applications/audio/musly/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/musly/default.nix b/pkgs/applications/audio/musly/default.nix
index cb61214b51d8..47370d4bc2f7 100644
--- a/pkgs/applications/audio/musly/default.nix
+++ b/pkgs/applications/audio/musly/default.nix
@@ -28,6 +28,6 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.mpl20;
     maintainers = with maintainers; [ ggpeti ];
-    platforms = with platforms; [ darwin linux ];
+    platforms = with platforms; darwin ++ linux;
   };
 }
