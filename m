From: "Bruno Bzeznik" <Bruno.Bzeznik@imag.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/os-specific/linux/libpsm2/default.nix
Date: Fri, 24 Apr 2020 07:48:41 +0000
Message-ID: <85920.patch.e243bdfb9cd0@nixpkgs.nixlore.dev>
In-Reply-To: <85920@nixpkgs.nixlore.dev>
References: <85920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85920/commits/e243bdfb9cd0c1614ec893086064246714ccdbd7
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: markuskowa <markus.kowalewski@gmail.com>
---
 pkgs/os-specific/linux/libpsm2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/libpsm2/default.nix b/pkgs/os-specific/linux/libpsm2/default.nix
index 0b1f5b7e4005..b9e41380da8c 100644
--- a/pkgs/os-specific/linux/libpsm2/default.nix
+++ b/pkgs/os-specific/linux/libpsm2/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/intel/opa-psm2";
     description = "The PSM2 library supports a number of fabric media and stacks";
     license = with licenses; [ gpl2 bsd3 ];
-    platforms = platforms.linux;
+   platforms = [ "x86_64-linux" ];
     maintainers = [ maintainers.bzizou ];
   };
 }
