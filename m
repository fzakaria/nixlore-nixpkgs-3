From: "Renato Alves" <alves.rjc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zathura: disable synctexSupport by default
Date: Thu, 20 Sep 2018 18:35:20 +0000
Message-ID: <47033.patch.4655ebcfed4d@nixpkgs.nixlore.dev>
In-Reply-To: <47033@nixpkgs.nixlore.dev>
References: <47033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47033/commits/4655ebcfed4d08105284520ed9862e358f7c6fb9
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If enabled, zathura currently fails to build on 18.09
---
 pkgs/applications/misc/zathura/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/zathura/default.nix b/pkgs/applications/misc/zathura/default.nix
index e67bebb37100..92a9163336ca 100644
--- a/pkgs/applications/misc/zathura/default.nix
+++ b/pkgs/applications/misc/zathura/default.nix
@@ -1,4 +1,4 @@
-{ pkgs, useMupdf ? true, synctexSupport ? true }:
+{ pkgs, useMupdf ? true, synctexSupport ? false }:
 
 let
   callPackage = pkgs.newScope self;
