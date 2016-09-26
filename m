From: "Justin Weiss" <justin@justinweiss.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing: enable the darwin platform
Date: Mon, 26 Sep 2016 23:11:49 +0000
Message-ID: <18990.patch.829cbb8c86a4@nixpkgs.nixlore.dev>
In-Reply-To: <18990@nixpkgs.nixlore.dev>
References: <18990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18990/commits/829cbb8c86a449e0644e5205cb8458a388b601e4
X-GitHub-Login: justinweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/syncthing/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index 82e0cce47d66..49b969e8f6bf 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -34,6 +34,6 @@ stdenv.mkDerivation rec {
     description = "Open Source Continuous File Synchronization";
     license = stdenv.lib.licenses.mpl20;
     maintainers = with stdenv.lib.maintainers; [ pshendry joko peterhoeg ];
-    platforms = with stdenv.lib.platforms; linux ++ freebsd ++ openbsd ++ netbsd;
+    platforms = stdenv.lib.platforms.unix;
   };
 }
