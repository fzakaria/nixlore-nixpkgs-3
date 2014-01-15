From: "Roger Mason" <rmason@mun.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Add CERN ROOT package
Date: Wed, 15 Jan 2014 19:54:09 +0000
Message-ID: <1532.patch.a2f7742176e1@nixpkgs.nixlore.dev>
In-Reply-To: <1532@nixpkgs.nixlore.dev>
References: <1532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1532/commits/a2f7742176e1a8c5297c10a22f8682ea4de7cde3
X-GitHub-Login: sprock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/physics/root/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/physics/root/default.nix b/pkgs/applications/science/physics/root/default.nix
index 40db44e4551e..07cc266c7f67 100644
--- a/pkgs/applications/science/physics/root/default.nix
+++ b/pkgs/applications/science/physics/root/default.nix
@@ -21,5 +21,7 @@ stdenv.mkDerivation rec {
     description = "ROOT - A data analysis framework";
     homepage = http://root.cern.ch/drupal/;
     platforms = stdenv.lib.platforms.mesaPlatforms;
+    maintainers = [ stdenv.lib.maintainers.sprock ];
+    license = stdenv.lib.license.lgpl21;
   };
 }
