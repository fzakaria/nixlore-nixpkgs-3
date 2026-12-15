From: "Channing He" <channinghey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] komodo: 2.3.4 -> 2.4.0
Date: Tue, 15 Dec 2026 03:14:56 +0000
Message-ID: <602619.patch.f476bff4d521@nixpkgs.nixlore.dev>
In-Reply-To: <602619@nixpkgs.nixlore.dev>
References: <602619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602619/commits/f476bff4d521d6ec49db1410e9c98c77e4beb88d
X-GitHub-Login: ChanningHe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/moghtech/komodo/releases/tag/v2.4.0
Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/doc/manual/release-notes/rl-2705.section.md |  2 ++
 pkgs/by-name/ko/komodo/package.nix                | 12 ++++++++----
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 007b6522bfe4..4b4387d9e31a 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -40,6 +40,8 @@
 
 - `shellhub-agent` was updated to 0.32.0. The agent now refuses a plain `http://` value for [](#opt-services.shellhub-agent.server) on a host that is not loopback. To keep a plain HTTP server, set `systemd.services.shellhub-agent.environment.SHELLHUB_ALLOW_INSECURE_SERVER = "true"`. SFTP for accounts with a restricted shell (for example `nologin` or `git-shell`) now needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS = "true"` in the same place.
 
+- `komodo` is now 2.4.0. Komodo 2.4.0 removes Periphery passkey authentication, and `services.komodo-periphery.passkeyFiles` no longer has any effect. Configure `services.komodo-periphery.auth.corePublicKeys` instead. On first start, Core encrypts the data it stores in its database, and Core and Periphery add a post-quantum key to their private key files. Komodo 2.3 cannot read either change. Back up the database and the private key files before upgrading. To roll back to Komodo 2.3, restore both backups. See the [upstream release notes](https://github.com/moghtech/komodo/releases/tag/v2.4.0) for all breaking changes.
+
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/by-name/ko/komodo/package.nix b/pkgs/by-name/ko/komodo/package.nix
index 6a71b7972d26..0b8c5afdbca6 100644
--- a/pkgs/by-name/ko/komodo/package.nix
+++ b/pkgs/by-name/ko/komodo/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
+  aws-lc,
   openssl,
   nix-update-script,
   nixosTests,
@@ -10,20 +11,23 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "komodo";
-  version = "2.3.4";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "moghtech";
     repo = "komodo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HnxXeezxg6wC32i8VzR52CDXE9n2cPACXt1JaPDVHQc=";
+    hash = "sha256-FleuLeJfKu78Y4fy4p4NVV72sw6E4/rEip7gkylDNFE=";
   };
 
-  cargoHash = "sha256-osXM1QQ4m8rF3MFgmM3IHUwS//r3GUeFi0xeziWGazg=";
+  cargoHash = "sha256-ywcMhhlbqUQtkrhK/wgHG6BOffOAy3HffLmdX3krzHU=";
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    aws-lc
+    openssl
+  ];
 
   # disable for check. document generation is fail
   # > error: doctest failed, to rerun pass `-p komodo_client --doc`
