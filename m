From: "Raphael Borun Das Gupta" <git@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] WIP: sky: don't include vendored libs
Date: Thu, 16 Apr 2020 15:54:51 +0000
Message-ID: <85381.patch.22beae3790a2@nixpkgs.nixlore.dev>
In-Reply-To: <85381@nixpkgs.nixlore.dev>
References: <85381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85381/commits/22beae3790a273de3fe29270c3f0cecee37b01e3
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/instant-messengers/sky/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/sky/default.nix b/pkgs/applications/networking/instant-messengers/sky/default.nix
index 986a59948cf3..8c82f16c568b 100644
--- a/pkgs/applications/networking/instant-messengers/sky/default.nix
+++ b/pkgs/applications/networking/instant-messengers/sky/default.nix
@@ -49,9 +49,8 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     ls -al ./
-    mkdir -p "$out/bin" "$out/lib" "$out/share"
+    mkdir -p "$out/bin" "$out/share"
     cp -a lib/sky/* $out/bin/
-    cp -aR lib/sky/lib64/* "$out/lib/"
     cp -a lib/sky/man.sh "$out/bin"
     chmod +x $out/bin/sky
     cp -a share/* "$out/share"
