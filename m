From: "Richard Wallace" <rwallace@thewallacepack.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] there is no bin/ directory
Date: Fri, 05 Dec 2014 21:58:25 +0000
Message-ID: <5237.patch.1cddfd69c46f@nixpkgs.nixlore.dev>
In-Reply-To: <5237@nixpkgs.nixlore.dev>
References: <5237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5237/commits/1cddfd69c46f7a839ea06aab5fc7a7cb320a58fc
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/hipchat/default.nix           | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/hipchat/default.nix b/pkgs/applications/networking/instant-messengers/hipchat/default.nix
index 22e8a97466b3..ed67e6050d0c 100644
--- a/pkgs/applications/networking/instant-messengers/hipchat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/hipchat/default.nix
@@ -75,8 +75,6 @@ stdenv.mkDerivation {
     mv opt/HipChat/lib/ $d
     mv usr/share $out
 
-    patchShebangs $out/bin
-
     for file in $(find $d -type f); do
         patchelf --set-interpreter "$(cat $NIX_GCC/nix-support/dynamic-linker)" $file || true
         patchelf --set-rpath ${rpath}:\$ORIGIN $file || true
