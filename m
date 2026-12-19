From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radar: 1.23.1 -> 1.24.1
Date: Sat, 19 Dec 2026 07:42:22 +0000
Message-ID: <604561.patch.ed4486df2d78@nixpkgs.nixlore.dev>
In-Reply-To: <604561@nixpkgs.nixlore.dev>
References: <604561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604561/commits/ed4486df2d7855e6e16c07b5e1615753f2b9ba7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radar/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/radar/package.nix b/pkgs/by-name/ra/radar/package.nix
index 80e2567d4ccf..6c14c1214146 100644
--- a/pkgs/by-name/ra/radar/package.nix
+++ b/pkgs/by-name/ra/radar/package.nix
@@ -9,20 +9,20 @@
   nix-update-script,
 }:
 let
-  version = "1.23.1";
+  version = "1.24.1";
 
   src = fetchFromGitHub {
     owner = "skyhook-io";
     repo = "radar";
     tag = "v${version}";
-    hash = "sha256-TadriOlpiZZHiZHb9qcM01apC6nB4xjjxKL7xepj3Lc=";
+    hash = "sha256-sEdZB3KuIOx/clwSvNjRSBHcmFEvgEtPv7qVu22RtoM=";
   };
 
   frontend = buildNpmPackage {
     pname = "radar-web";
     inherit version src;
 
-    npmDepsHash = "sha256-NXNvqHpzN5jNHQHKeSYvXWdi+qK+XwXvslbXJiMdjmo=";
+    npmDepsHash = "sha256-GN9SwKPJdY3ZGE70NO5J8qwRBBS3pTfwj2qgSxBTU58=";
     npmDepsFetcherVersion = 2;
 
     npmWorkspace = "web";
@@ -40,7 +40,7 @@ buildGoModule (finalAttrs: {
 
   __structuredAttrs = true;
 
-  vendorHash = "sha256-Gz6k3iDEcAUPFE7lMQhBKRnjKVrMRoQFKWsh1N3ojj4=";
+  vendorHash = "sha256-Bd6V3/e+TpVkXUXbfBnCyci8WrCQP1oTQelBHOZp0oc=";
 
   subPackages = [ "cmd/explorer" ];
 
