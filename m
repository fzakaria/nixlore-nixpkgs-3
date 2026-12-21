From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] ultimate-doom-builder: simplify src fetching with postCheckout
Date: Mon, 21 Dec 2026 21:33:47 +0000
Message-ID: <605724.patch.7efce8f7f216@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/7efce8f7f216d5652df3b4b1c24967058fe5ab5a
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ultimate-doom-builder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ul/ultimate-doom-builder/package.nix b/pkgs/by-name/ul/ultimate-doom-builder/package.nix
index e90574b75d89..2b452a0df57b 100644
--- a/pkgs/by-name/ul/ultimate-doom-builder/package.nix
+++ b/pkgs/by-name/ul/ultimate-doom-builder/package.nix
@@ -27,10 +27,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-6L8dND/QGK4j5rllO7RyErPDb4x04vAbIZC1BYJME9c=";
     # The build embeds the commit count and short hash, which upstream reads from git
     deepClone = true;
-    postFetch = ''
+    leaveDotGit = false;
+    postCheckout = ''
       git -C "$out" rev-list --count HEAD > "$out/COMMIT_COUNT"
       git -C "$out" rev-parse --short=7 HEAD > "$out/COMMIT_HASH"
-      rm -rf "$out/.git"
     '';
   };
 
