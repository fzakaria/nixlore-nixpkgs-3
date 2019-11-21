From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] phpPackages.protobuf: Mark broken on php74
Date: Thu, 21 Nov 2019 22:01:50 +0000
Message-ID: <73883.patch.ec8203130bd1@nixpkgs.nixlore.dev>
In-Reply-To: <73883@nixpkgs.nixlore.dev>
References: <73883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73883/commits/ec8203130bd14280c255f63599d8caaabcf3f0cc
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 580bb0e5856c..8cd93be4e501 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -493,6 +493,7 @@ let
       '';
       license = licenses.bsd3;
       homepage = "https://developers.google.com/protocol-buffers/";
+      broken = isPhp74; # Build error
     };
   };
 
