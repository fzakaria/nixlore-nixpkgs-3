From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release: pass individual netboot files through
Date: Thu, 19 Jul 2018 09:18:59 +0000
Message-ID: <43805.patch.08c04e0c9ec4@nixpkgs.nixlore.dev>
In-Reply-To: <43805@nixpkgs.nixlore.dev>
References: <43805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43805/commits/08c04e0c9ec49897ab9ed6c442ead687877ef6fe
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/release.nix b/nixos/release.nix
index f11f372335a0..3f9ddb60cc1f 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -122,6 +122,8 @@ let
           echo "file ipxe $out/netboot.ipxe" >> $out/nix-support/hydra-build-products
         '';
         preferLocalBuild = true;
+        # Allow acquiring individual files from netboot channel attr
+        inherit (build) netbootRamdisk kernel netbootIpxeScript;
       };
 
 in rec {
