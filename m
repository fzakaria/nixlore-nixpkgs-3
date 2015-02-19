From: "Andraz Brodnik" <brodul@brodul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Change to .
Date: Thu, 19 Feb 2015 18:10:10 +0000
Message-ID: <6456.patch.787039ceeb28@nixpkgs.nixlore.dev>
In-Reply-To: <6456@nixpkgs.nixlore.dev>
References: <6456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6456/commits/787039ceeb28dda2a6384b1659debde7e6a6e85d
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/scrolls/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/scrolls/default.nix b/pkgs/games/scrolls/default.nix
index f4bd0106a4ee..70d68d6e6b29 100644
--- a/pkgs/games/scrolls/default.nix
+++ b/pkgs/games/scrolls/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
     cp -r ../Scrolls_Data "$out/opt/Scrolls/"
     chmod +x "$out/opt/Scrolls/Scrolls"
 
-    patchelf --set-interpreter $(cat $NIX_GCC/nix-support/dynamic-linker) \
+    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
       --set-rpath "$libPath" "$out/opt/Scrolls/Scrolls"
 
     mkdir "$out/bin"
