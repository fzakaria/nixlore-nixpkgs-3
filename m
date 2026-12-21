From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] qui: use buildGoModule
Date: Mon, 21 Dec 2026 23:17:41 +0000
Message-ID: <605759.patch.7bb7ac69be55@nixpkgs.nixlore.dev>
In-Reply-To: <605759@nixpkgs.nixlore.dev>
References: <605759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605759/commits/7bb7ac69be55c4a1a3ee0f8393afd5944c7ae724
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221231741.oI_XA_kDxJm0mmwJnYRtjr2D9qhmkkxK7wNqPTgmjjk@z>

Assisted-by: OpenCode (Claude Opus 5.5)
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
