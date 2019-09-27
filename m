From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] clarissa: fix not_by-name
Date: Fri, 27 Sep 2019 15:48:27 +0000
Message-ID: <69660.patch.5d25b4714265@nixpkgs.nixlore.dev>
In-Reply-To: <69660@nixpkgs.nixlore.dev>
References: <69660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69660/commits/5d25b4714265d5e8b5004eba648e6c0c4fb7c925
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 21e057e4d58b..5fb0787fa1fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1853,9 +1853,11 @@ with pkgs;
     withDriver = false;
   };
 
-  clarissa = callPackage ../tools/networking/clarissa { };
-  clar = callPackage ../tools/networking/clarissa/clar.nix { };
-  clar-oui = callPackage ../tools/networking/clarissa/oui.nix { };
+  inherit ({ # workaround for keeping the packages in 1 directory outside of by-name
+    clarissa = callPackage ../tools/networking/clarissa { };
+    clar = callPackage ../tools/networking/clarissa/clar.nix { };
+    clar-oui = callPackage ../tools/networking/clarissa/oui.nix { };
+  }) clarissa clar clar-oui;
 
   fedora-backgrounds = callPackage ../data/misc/fedora-backgrounds { };
 
