From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] create-cycle-app: unpin nodePackages version
Date: Fri, 09 Nov 2018 08:52:44 +0000
Message-ID: <50003.patch.d688cedce10b@nixpkgs.nixlore.dev>
In-Reply-To: <50003@nixpkgs.nixlore.dev>
References: <50003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50003/commits/d688cedce10ba96cc12222bb37f4747d837ac7fb
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f65ed6d6f60d..47a8470af1a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2078,7 +2078,7 @@ with pkgs;
 
   crackxls = callPackage ../tools/security/crackxls { };
 
-  create-cycle-app = nodePackages_8_x.create-cycle-app;
+  create-cycle-app = nodePackages.create-cycle-app;
 
   createrepo_c = callPackage ../tools/package-management/createrepo_c { };
 
