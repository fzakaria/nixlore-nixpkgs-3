From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] buildGoPackage: update Go to version 1.12
Date: Wed, 06 Mar 2019 00:09:29 +0000
Message-ID: <56927.patch.89da25fecbd7@nixpkgs.nixlore.dev>
In-Reply-To: <56927@nixpkgs.nixlore.dev>
References: <56927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56927/commits/89da25fecbd7760eebad7ee87391d945db2a45db
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91f9aaf23b30..b71d7cad4cef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13327,8 +13327,11 @@ in
   buildGo111Package = callPackage ../development/go-modules/generic {
     go = buildPackages.go_1_11;
   };
+  buildGo112Package = callPackage ../development/go-modules/generic {
+    go = buildPackages.go_1_12;
+  };
 
-  buildGoPackage = buildGo111Package;
+  buildGoPackage = buildGo112Package;
 
   go2nix = callPackage ../development/tools/go2nix { };
 
