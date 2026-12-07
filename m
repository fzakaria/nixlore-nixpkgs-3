From: "Harshith reddy" <me.harshithreddy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply batched suggestions from code review
Date: Mon, 07 Dec 2026 09:45:31 +0000
Message-ID: <598685.patch.5b6909e6a377@nixpkgs.nixlore.dev>
In-Reply-To: <598685@nixpkgs.nixlore.dev>
References: <598685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598685/commits/5b6909e6a3778328a90498a31f7d7e8040316d24
X-GitHub-Login: NotHr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Guelakais <koroyeldiores@gmail.com>
---
 pkgs/by-name/za/zasper/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/za/zasper/package.nix b/pkgs/by-name/za/zasper/package.nix
index 1353c1364c6b..45b386545379 100644
--- a/pkgs/by-name/za/zasper/package.nix
+++ b/pkgs/by-name/za/zasper/package.nix
@@ -30,7 +30,11 @@ buildGoModule (finalAttrs: {
     sourceRoot = "${finalAttrs.src.name}/ui";
 
     __structuredAttrs = true;
+    
+    strictDeps = true;
+    
     nodejs = nodejs_22;
+    
     npmDepsHash = "sha256-oUod24CF7K9A8CYSF6VaCiRGZqWxVNG6fDjV6UNzEeY=";
 
     installPhase = ''
