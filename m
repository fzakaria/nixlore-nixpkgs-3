From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/28] sequoia-wot: add updateScript
Date: Sat, 05 Dec 2026 22:12:45 +0000
Message-ID: <598119.patch.613266ce4680@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/613266ce4680500a80db1faa605cd2c9701aee2c
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-wot/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
index 891007d557a1..90cb38dd9a0b 100644
--- a/pkgs/by-name/se/sequoia-wot/package.nix
+++ b/pkgs/by-name/se/sequoia-wot/package.nix
@@ -6,6 +6,7 @@
   fetchpatch,
   aws-lc,
   installShellFiles,
+  nix-update-script,
   pkg-config,
   nettle_3,
   openssl,
@@ -101,6 +102,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
       target/*/release/build/sequoia-wot-tools/*/out/sq-wot-path.1
   '';
 
+  passthru.updateScript = nix-update-script {
+    # Skip "post quantum releases", see:
+    # - https://github.com/NixOS/nixpkgs/pull/589823
+    # - https://gitlab.com/sequoia-pgp/sequoia-sq/-/work_items/605
+    # - https://sequoia-pgp.org/blog/2025/11/15/202511-post-quantum-cryptography/
+    extraArgs = [
+      "--version-regex"
+      "^v([0-9.]+)$"
+    ];
+  };
+
   meta = {
     description = "Rust CLI tool for authenticating bindings and exploring a web of trust";
     homepage = "https://gitlab.com/sequoia-pgp/sequoia-wot";
