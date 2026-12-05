From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/28] sequoia-wot: fix missing man pages and shell completions
Date: Sat, 05 Dec 2026 22:12:40 +0000
Message-ID: <598119.patch.e6f14f8124d1@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/e6f14f8124d1e5660e382b3092968b9b1bca2503
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-wot/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
index 5254931f5c1a..a27048a553ab 100644
--- a/pkgs/by-name/se/sequoia-wot/package.nix
+++ b/pkgs/by-name/se/sequoia-wot/package.nix
@@ -65,17 +65,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # https://gitlab.com/sequoia-pgp/sequoia-wot/-/issues/56
   postInstall = ''
     installShellCompletion --cmd sq-wot \
-      --bash target/*/release/build/sequoia-wot-*/out/sq-wot.bash \
-      --fish target/*/release/build/sequoia-wot-*/out/sq-wot.fish \
-      --zsh  target/*/release/build/sequoia-wot-*/out/_sq-wot
+      --bash target/*/release/build/sequoia-wot-tools/*/out/sq-wot.bash \
+      --fish target/*/release/build/sequoia-wot-tools/*/out/sq-wot.fish \
+      --zsh  target/*/release/build/sequoia-wot-tools/*/out/_sq-wot
     # Also elv and powershell are generated there
     installManPage \
-      target/*/release/build/sequoia-wot-*/out/sq-wot.1 \
-      target/*/release/build/sequoia-wot-*/out/sq-wot-authenticate.1 \
-      target/*/release/build/sequoia-wot-*/out/sq-wot-lookup.1 \
-      target/*/release/build/sequoia-wot-*/out/sq-wot-identify.1 \
-      target/*/release/build/sequoia-wot-*/out/sq-wot-list.1 \
-      target/*/release/build/sequoia-wot-*/out/sq-wot-path.1
+      target/*/release/build/sequoia-wot-tools/*/out/sq-wot.1 \
+      target/*/release/build/sequoia-wot-tools/*/out/sq-wot-authenticate.1 \
+      target/*/release/build/sequoia-wot-tools/*/out/sq-wot-lookup.1 \
+      target/*/release/build/sequoia-wot-tools/*/out/sq-wot-identify.1 \
+      target/*/release/build/sequoia-wot-tools/*/out/sq-wot-list.1 \
+      target/*/release/build/sequoia-wot-tools/*/out/sq-wot-path.1
   '';
 
   meta = {
