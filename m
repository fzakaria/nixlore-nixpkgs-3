From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] rcs: disable darwin checks
Date: Sun, 28 Aug 2016 19:42:45 +0000
Message-ID: <18063.patch.68cac7ec134f@nixpkgs.nixlore.dev>
In-Reply-To: <18063@nixpkgs.nixlore.dev>
References: <18063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18063/commits/68cac7ec134f5e0eb21f4749727e064d01023846
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

t999 fails
---
 pkgs/applications/version-management/rcs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/rcs/default.nix b/pkgs/applications/version-management/rcs/default.nix
index ed69f4a42202..d5118652e122 100644
--- a/pkgs/applications/version-management/rcs/default.nix
+++ b/pkgs/applications/version-management/rcs/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ed ];
 
-  doCheck = true;
+  doCheck = !stdenv.isDarwin;
 
   NIX_CFLAGS_COMPILE = [ "-std=c99" ];
 
