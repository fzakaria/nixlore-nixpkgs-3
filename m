From: "Ambroz Bizjak" <ambrop7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] Fix cross compiling regression due to gcc->cc renaming.
Date: Thu, 05 Feb 2015 20:48:25 +0000
Message-ID: <6184.patch.0a8ca604b416@nixpkgs.nixlore.dev>
In-Reply-To: <6184@nixpkgs.nixlore.dev>
References: <6184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6184/commits/0a8ca604b4163a0f0854d14e4463a7aff9f843d0
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/adapters.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 282d59d590a6..81231fdf97a1 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -114,6 +114,7 @@ rec {
         };
     } // {
       inherit cross gccCross binutilsCross;
+      ccCross = gccCross;
     };
 
 
