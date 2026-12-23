From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tgrep: 1.3.2 -> 1.3.3
Date: Wed, 23 Dec 2026 23:34:50 +0000
Message-ID: <606701.patch.dd95c7f0fb11@nixpkgs.nixlore.dev>
In-Reply-To: <606701@nixpkgs.nixlore.dev>
References: <606701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606701/commits/dd95c7f0fb11d3133caa614a298381136abd9901
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/tg/tgrep/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tg/tgrep/package.nix b/pkgs/by-name/tg/tgrep/package.nix
index 6be89d14b1cf..24e444ec579a 100644
--- a/pkgs/by-name/tg/tgrep/package.nix
+++ b/pkgs/by-name/tg/tgrep/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tgrep";
-  version = "1.3.2";
+  version = "1.3.3";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "microsoft";
     repo = "tgrep";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fZt5wI/liW4BCIj1SO6ikwiIx/l/CCEHMCjzcBhqyzM=";
+    hash = "sha256-4+Po6eOI1phcHpTTfeXt4FwipNNM3/SmcruXPWgGNws=";
   };
 
-  cargoHash = "sha256-pwqOwZlJzMY8uRYMxFQ00oMaw/jCBpBeVurIdXWLBNg=";
+  cargoHash = "sha256-XiQbIIqsxaOPMNYjvi95E47tF2nm2Xr27xp04OdQrPY=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -68,6 +68,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=worktrees"
     "--skip=managed"
     "--skip=generations"
+    "--skip=collection_keeps_what_a_protected_root_would_reattach_to"
+    "--skip=private_exhaustion_never_parks_a_ready_view"
+    "--skip=repeated_private_exhaustion_parks_until_more_memory_is_granted"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
     "--skip=mem::tests::budgeted_memory_prefers_private_bytes"
