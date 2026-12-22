From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] qui: use buildGoModule
Date: Tue, 22 Dec 2026 17:26:24 +0000
Message-ID: <606041.patch.193e82969600@nixpkgs.nixlore.dev>
In-Reply-To: <606041@nixpkgs.nixlore.dev>
References: <606041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606041/commits/193e8296960069f7af8db974ecc30b7cbeee85b0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Claude Opus 5.5)
(cherry picked from commit 7bb7ac69be55c4a1a3ee0f8393afd5944c7ae724)
---
 pkgs/by-name/qu/qui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 43bfcd8441c7..7046a009863c 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGo127Module,
+  buildGoModule,
   fetchFromGitHub,
   stdenvNoCC,
   nixosTests,
@@ -11,7 +11,7 @@
   pnpmConfigHook,
   versionCheckHook,
 }:
-buildGo127Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "qui";
   version = "1.39.0";
   src = fetchFromGitHub {
