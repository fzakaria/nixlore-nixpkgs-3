From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix: use curl with c-ares resolver
Date: Thu, 07 Jun 2018 01:13:52 +0000
Message-ID: <41609.patch.55478599ebae@nixpkgs.nixlore.dev>
In-Reply-To: <41609@nixpkgs.nixlore.dev>
References: <41609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41609/commits/55478599ebae025e8e943976c61197173aa02ff8
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The threaded resolver enabled in 7.60 causes name resolution timeouts with the
way Nix uses curl API.
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13a2289ecdf7..f14eda76d42d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20888,6 +20888,7 @@ with pkgs;
   inherit (callPackages ../tools/package-management/nix {
       storeDir = config.nix.storeDir or "/nix/store";
       stateDir = config.nix.stateDir or "/nix/var";
+      curl = curl.override { c-aresSupport = true; };
       })
     nix
     nix1
