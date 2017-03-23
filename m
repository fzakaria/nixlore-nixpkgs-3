From: "Peter Jones" <pjones@devalot.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geda: fix build by using guile_2_0 instead of latest ver
Date: Thu, 23 Mar 2017 22:06:51 +0000
Message-ID: <24257.patch.7444cad2f6e3@nixpkgs.nixlore.dev>
In-Reply-To: <24257@nixpkgs.nixlore.dev>
References: <24257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24257/commits/7444cad2f6e3ccfa27c70b52389621c13b6cbf1e
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gEDA is failing to build on unstable because of the recent upgrade of
guile.
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 93d79b1e0ed3..a6ec9a784651 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17515,7 +17515,9 @@ with pkgs;
 
   caneda = callPackage ../applications/science/electronics/caneda { };
 
-  geda = callPackage ../applications/science/electronics/geda { };
+  geda = callPackage ../applications/science/electronics/geda {
+    guile = guile_2_0;
+  };
 
   gerbv = callPackage ../applications/science/electronics/gerbv { };
 
