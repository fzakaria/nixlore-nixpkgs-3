From: "kklas" <kresimir.klas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: add nodePackages_6_x to all-packages.nix
Date: Fri, 06 May 2016 23:51:50 +0000
Message-ID: <15281.patch.491b7c2f15bf@nixpkgs.nixlore.dev>
In-Reply-To: <15281@nixpkgs.nixlore.dev>
References: <15281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15281/commits/491b7c2f15bf96118129b4179a25d57d90761f1f
X-GitHub-Login: kklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98aee99dda64..a294e5e94cb5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2217,6 +2217,8 @@ in
   else
     nodejs-4_x;
 
+  nodePackages_6_x = callPackage ./node-packages.nix { self = nodePackages_6_x; nodejs = nodejs-6_x; };
+
   nodePackages_5_x = callPackage ./node-packages.nix { self = nodePackages_5_x; nodejs = nodejs-5_x; };
 
   nodePackages_4_x = callPackage ./node-packages.nix { self = nodePackages_4_x; nodejs = nodejs-4_x; };
