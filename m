From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cosign: build with Go 1.27
Date: Thu, 17 Dec 2026 09:39:12 +0000
Message-ID: <603608.patch.605a64e6eb8c@nixpkgs.nixlore.dev>
In-Reply-To: <603608@nixpkgs.nixlore.dev>
References: <603608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603608/commits/605a64e6eb8ce6903855f8c48e1d771f85825253
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: unstable is already using Go 1.27
---
 pkgs/by-name/co/cosign/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cosign/package.nix b/pkgs/by-name/co/cosign/package.nix
index 5ca15505b4b9..6b12a7a227c5 100644
--- a/pkgs/by-name/co/cosign/package.nix
+++ b/pkgs/by-name/co/cosign/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   pcsclite,
   pkg-config,
@@ -11,7 +11,7 @@
   testers,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "cosign";
   version = "3.1.6";
 
