From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] Revert "nixos/fonts: Add unifont to list of default fonts."
Date: Fri, 18 Dec 2015 08:20:35 +0000
Message-ID: <11804.patch.9c31c72cafe5@nixpkgs.nixlore.dev>
In-Reply-To: <11804@nixpkgs.nixlore.dev>
References: <11804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11804/commits/9c31c72cafe536e0c21238b2d47a23bfe7d1b033
X-GitHub-Login: AveryLychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 53746ff9d2e57fc8be880ca7b99168544841a681 because
it increases default system closure size significantly. It's also
unnecessary - people can always add fonts themselves.
---
 nixos/modules/config/fonts/fonts.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/config/fonts/fonts.nix b/nixos/modules/config/fonts/fonts.nix
index ea0a67038572..a3fa4bd97783 100644
--- a/nixos/modules/config/fonts/fonts.nix
+++ b/nixos/modules/config/fonts/fonts.nix
@@ -31,7 +31,6 @@ with lib;
         pkgs.xorg.fontbh100dpi
         pkgs.xorg.fontmiscmisc
         pkgs.xorg.fontcursormisc
-        pkgs.unifont
       ];
 
   };
