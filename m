From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] sundials: use python3
Date: Tue, 11 Feb 2020 21:13:30 +0000
Message-ID: <79864.patch.f93a4389b9ad@nixpkgs.nixlore.dev>
In-Reply-To: <79864@nixpkgs.nixlore.dev>
References: <79864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79864/commits/f93a4389b9ad41b7af85f5f1e7e98caf8018855f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14ed58a1086d..97cb0d5e22dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14437,7 +14437,9 @@ in
     withQt5 = false;
   };
 
-  sundials = callPackage ../development/libraries/sundials { };
+  sundials = callPackage ../development/libraries/sundials {
+    python = python3;
+  };
 
   sundials_2 = callPackage ../development/libraries/sundials/2.x.nix {
     python = python3;
