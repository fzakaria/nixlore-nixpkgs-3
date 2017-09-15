From: "Harmen" <harm@dds.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add buildGo19Package and use as default
Date: Fri, 15 Sep 2017 08:10:44 +0000
Message-ID: <29411.patch.526141d96a0f@nixpkgs.nixlore.dev>
In-Reply-To: <29411@nixpkgs.nixlore.dev>
References: <29411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29411/commits/526141d96a0f37abf93a8cab04c07d8ad8c0e0c6
X-GitHub-Login: alicebob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3f49d1625b5..76d3466a8988 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11032,7 +11032,11 @@ with pkgs;
     go = go_1_8;
   };
 
-  buildGoPackage = buildGo18Package;
+  buildGo19Package = callPackage ../development/go-modules/generic {
+    go = go_1_9;
+  };
+
+  buildGoPackage = buildGo19Package;
 
   go2nix = callPackage ../development/tools/go2nix { };
 
