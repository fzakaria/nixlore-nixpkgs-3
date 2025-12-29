From: "SchweGELBin" <schwegelbin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matrix-conduit: default database backend to rocksdb on 27.05 or later
Date: Mon, 29 Dec 2025 15:15:19 +0000
Message-ID: <475068.patch.b5658a8f0a23@nixpkgs.nixlore.dev>
In-Reply-To: <475068@nixpkgs.nixlore.dev>
References: <475068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475068/commits/b5658a8f0a23599fba447377a3f7fcb6079cd7a3
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 nixos/modules/services/matrix/conduit.nix         | 4 ++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 03a4254d5017..8ddec51b5c0d 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -98,6 +98,8 @@
 
 - `komodo` is now 2.4.0. Komodo 2.4.0 removes Periphery passkey authentication, and `services.komodo-periphery.passkeyFiles` is removed. Set [](#opt-services.komodo-periphery.auth.corePublicKeys) before upgrading: without it, Periphery trusts the first Core that connects. Back up the Core database and the private key files before upgrading, because Komodo 2.3 cannot read them after the first start of 2.4. See the [upstream release notes](https://github.com/moghtech/komodo/releases/tag/v2.4.0) for all breaking changes.
 
+- `matrix-conduit` now uses rocksdb as the default database backend when `system.stateVersion` is set to `"27.05"` or later. A manual migration is necessary if you used sqlite as the backend before.
+
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/matrix/conduit.nix b/nixos/modules/services/matrix/conduit.nix
index 3d33980f6c9e..e6c345368474 100644
--- a/nixos/modules/services/matrix/conduit.nix
+++ b/nixos/modules/services/matrix/conduit.nix
@@ -106,8 +106,8 @@ in
               "sqlite"
               "rocksdb"
             ];
-            default = "sqlite";
-            example = "rocksdb";
+            default = if lib.versionAtLeast config.system.stateVersion "27.05" then "rocksdb" else "sqlite";
+            defaultText = lib.literalExpression ''if lib.versionAtLeast config.system.stateVersion "27.05" then "rocksdb" else "sqlite"'';
             description = ''
               The database backend for the service. Switching it on an existing
               instance will require manual migration of data.
