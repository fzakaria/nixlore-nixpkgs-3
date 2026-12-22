From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] notmuch-mailmover: drop RUST_LOG workaround
Date: Tue, 22 Dec 2026 11:38:14 +0000
Message-ID: <605959.patch.ce040208767f@nixpkgs.nixlore.dev>
In-Reply-To: <605959@nixpkgs.nixlore.dev>
References: <605959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605959/commits/ce040208767fdca5a3a7bd298ea2d530ef1a1cb9
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildRustPackage no longer exports an empty RUST_LOG.
---
 pkgs/by-name/no/notmuch-mailmover/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/no/notmuch-mailmover/package.nix b/pkgs/by-name/no/notmuch-mailmover/package.nix
index 8b7fbad73cc7..73f7a38746fe 100644
--- a/pkgs/by-name/no/notmuch-mailmover/package.nix
+++ b/pkgs/by-name/no/notmuch-mailmover/package.nix
@@ -21,8 +21,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-E3t7aWatRIc7pjLX6T8L8sNloz5H0qsTBOpKPvXbwEo=";
 
-  env.RUST_LOG = "info"; # needed for integration tests
-
   nativeBuildInputs = [
     installShellFiles
     pkg-config
