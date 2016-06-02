From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/29] goPackages.roaring: init at db18267a1ca5d1d4c9a91c23d585b1ce8e255e45
Date: Thu, 02 Jun 2016 00:11:56 +0000
Message-ID: <15914.patch.5ad86500c6e1@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/5ad86500c6e17907fd44dc48fd3525f7096bcf59
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 3d2992809602..90b10594115d 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2307,6 +2307,13 @@ let
     sha256 = "0f1jyd80grpr88gwhljx2x0xgsyzw07807n4z4axxxlybh5f0nh1";
   };
 
+  roaring = buildFromGitHub rec {
+    rev    = "db18267a1ca5d1d4c9a91c23d585b1ce8e255e45";
+    owner  = "RoaringBitmap";
+    repo   = "roaring";
+    sha256 = "0f79mdzn1p9x1yfr1psy5jpbayb12wfwwzsa4g98rnxlp6q7znsv";
+  };
+
   ipfs = buildFromGitHub{
     rev = "7070b4d878baad57dcc8da80080dd293aa46cabd";
     version = "2016-01-12";
