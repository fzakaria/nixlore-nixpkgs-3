From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] mariadb: pin llvmPackages_7
Date: Mon, 13 Apr 2020 13:40:54 +0000
Message-ID: <85151.patch.787f934b247e@nixpkgs.nixlore.dev>
In-Reply-To: <85151@nixpkgs.nixlore.dev>
References: <85151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85151/commits/787f934b247e41f7bb6d04959a66e0a111a0f0db
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d251723c56d..214bf41c5803 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16220,6 +16220,7 @@ in
   };
 
   mariadb = callPackage ../servers/sql/mariadb {
+    stdenv = if stdenv.cc.isClang then llvmPackages_7.stdenv else stdenv;
     # As per mariadb's cmake, "static jemalloc_pic.a can only be used up to jemalloc 4".
     # https://jira.mariadb.org/browse/MDEV-15034
     jemalloc450 = jemalloc450.override ({ disableInitExecTls = true; });
