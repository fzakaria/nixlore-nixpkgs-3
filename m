From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] surrealdb-surrealkv: drop package
Date: Tue, 29 Dec 2026 21:33:20 +0000
Message-ID: <609135.patch.031aa7a60a1f@nixpkgs.nixlore.dev>
In-Reply-To: <609135@nixpkgs.nixlore.dev>
References: <609135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609135/commits/031aa7a60a1f7f94b0a04f7558b55a9d1cef1b19
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* surrealdb now defaults to using surrealkv as backend. Thus, this
  package is now superfluous
* add top-level alias to indicate this change
---
 pkgs/by-name/su/surrealdb-surrealkv/package.nix | 16 ----------------
 pkgs/top-level/aliases.nix                      |  1 +
 2 files changed, 1 insertion(+), 16 deletions(-)
 delete mode 100644 pkgs/by-name/su/surrealdb-surrealkv/package.nix

diff --git a/pkgs/by-name/su/surrealdb-surrealkv/package.nix b/pkgs/by-name/su/surrealdb-surrealkv/package.nix
deleted file mode 100644
index c036e9e31023..000000000000
--- a/pkgs/by-name/su/surrealdb-surrealkv/package.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{
-  fetchFromGitHub,
-
-  surrealdb,
-}:
-(surrealdb.override { backend = "surrealkv"; }).overrideAttrs (
-  finalAttrs: previousAttrs: {
-    version = "4.0.2";
-    src = fetchFromGitHub {
-      inherit (previousAttrs.src) owner repo;
-      tag = "v${finalAttrs.version}";
-      hash = "sha256-xHSDT7UCWcv4KdVpDyPGoxlwCY6XecfxgBsRoMnZE+k=";
-    };
-    cargoHash = "sha256-GuFirWm1n+GUWFv9UgFElnThL4KV1K17udspXGJxjvY=";
-  }
-)
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7881b2651e5d..ae5b15858b63 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2794,6 +2794,7 @@ mapAliases {
   superTux = warnAlias "'superTux' has been renamed to 'supertux'" supertux; # Added 2026-02-12
   superTuxKart = warnAlias "'superTuxKart' has been renamed to 'supertuxkart'" supertuxkart; # Added 2026-02-12
   surge-XT = warnAlias "'surge-XT' has been renamed to 'surge-xt'" surge-xt; # Added 2026-02-12
+  surrealdb-surrealkv = warnAlias "surrealkv backend is now default for 'surrealdb', use 'surrealdb' instead" surrealdb; # Added 2026-12-29
   svg2pdf = throw "'svg2pdf' has been removed as it was unmaintained upstream. Consider using python3Packages.svglib instead."; # Added 2026-10-29
   svnfs = throw "'svnfs' has been removed as it was unmaintained upstream"; # Added 2026-06-01
   svox = warnAlias "'svox' has been renamed to/replaced by 'picotts'" picotts; # Added 2026-03-04
