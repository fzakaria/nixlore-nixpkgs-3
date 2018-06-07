From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nix: use curl with blocking resolver
Date: Thu, 07 Jun 2018 08:39:01 +0000
Message-ID: <41619.patch.d5b7e31dc5b7@nixpkgs.nixlore.dev>
In-Reply-To: <41619@nixpkgs.nixlore.dev>
References: <41619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41619/commits/d5b7e31dc5b74306f587a414d95dd6c6871256e6
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13a2289ecdf7..3cfcabbffb59 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20888,6 +20888,7 @@ with pkgs;
   inherit (callPackages ../tools/package-management/nix {
       storeDir = config.nix.storeDir or "/nix/store";
       stateDir = config.nix.stateDir or "/nix/var";
+      curl = curl.override { threadedResolverSupport = false; };
       })
     nix
     nix1
