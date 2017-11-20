From: "Yuri Aisaka" <yuri.aisaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix silly mistake (forgot update all-packages.nix entry)
Date: Mon, 20 Nov 2017 22:58:31 +0000
Message-ID: <31879.patch.60691163d0fb@nixpkgs.nixlore.dev>
In-Reply-To: <31879@nixpkgs.nixlore.dev>
References: <31879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31879/commits/60691163d0fb332dea884b4ed02e0b4d207f7a17
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 807a66ba9ae2..89b5d6706691 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -511,7 +511,7 @@ with pkgs;
     python3Packages = python34Packages;
   };
 
-  autoflake = callPackage ../development/python-modules/autoflake { };
+  autoflake = callPackage ../development/tools/analysis/autoflake { };
 
   avfs = callPackage ../tools/filesystems/avfs { };
 
