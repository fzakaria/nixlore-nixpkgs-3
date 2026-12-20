From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] zed-editor: unpin rustPackages_1_100
Date: Sun, 20 Dec 2026 21:34:01 +0000
Message-ID: <605228.patch.49a00fb92195@nixpkgs.nixlore.dev>
In-Reply-To: <605228@nixpkgs.nixlore.dev>
References: <605228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605228/commits/49a00fb921950f6a2ad81055266c382b1b2c5a1f
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-editor/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 6a7303b88dbb..5800d616bee3 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  rustPackages_1_100,
+  rustPlatform,
   fetchFromGitHub,
   cmake,
   pkg-config,
@@ -42,8 +42,6 @@
 }:
 
 let
-  # Zed uses str::trim_prefix and std::mem::DropGuard, stabilized in Rust 1.100.
-  inherit (rustPackages_1_100) rustPlatform;
   channel = "stable";
   executableName = "zeditor";
   # Based on vscode.fhs
