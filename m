From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/28] sequoia-wot: fix expired test data
Date: Sat, 05 Dec 2026 22:12:41 +0000
Message-ID: <598119.patch.4c89f59af509@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/4c89f59af5096ffdf30e5eb32e402d9c5940987f
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-wot/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
index a27048a553ab..6004090a9915 100644
--- a/pkgs/by-name/se/sequoia-wot/package.nix
+++ b/pkgs/by-name/se/sequoia-wot/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   rustPlatform,
   fetchFromGitLab,
+  fetchpatch,
   installShellFiles,
   pkg-config,
   nettle_3,
@@ -23,6 +24,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-ykQbFoMH9+HILSlqhPuuW0xaNnUpXiSbhzQfNo66IKc=";
 
+  patches = [
+    # Update expired test data
+    # https://gitlab.com/sequoia-pgp/sequoia-wot/-/merge_requests/159
+    (fetchpatch {
+      url = "https://gitlab.com/sequoia-pgp/sequoia-wot/-/commit/742de5c16aad24a9da9e4c895d47c9f7bc568908.patch";
+      hash = "sha256-q/32u4BtIM9jmmrbJiG9iegdEQ/czhhPpWr2eqtSSB0=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     rustPlatform.bindgenHook
