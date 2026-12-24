From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] godevccu: 0.11.0 -> 0.15.0
Date: Thu, 24 Dec 2026 23:04:03 +0000
Message-ID: <607080.patch.29292049417c@nixpkgs.nixlore.dev>
In-Reply-To: <607080@nixpkgs.nixlore.dev>
References: <607080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607080/commits/29292049417ce37e9c7265e33249df244c32d2c7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/godevccu/compare/v0.11.0...v0.15.0

Changelog: https://github.com/SukramJ/godevccu/blob/v0.15.0/CHANGELOG.md
---
 pkgs/by-name/go/godevccu/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/godevccu/package.nix b/pkgs/by-name/go/godevccu/package.nix
index 9dbc18299ca1..ab869ca352e5 100644
--- a/pkgs/by-name/go/godevccu/package.nix
+++ b/pkgs/by-name/go/godevccu/package.nix
@@ -1,23 +1,23 @@
 {
-  buildGo127Module,
+  buildGoModule,
   fetchFromGitHub,
   lib,
   nix-update-script,
 }:
 
-buildGo127Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "godevccu";
-  version = "0.11.0";
+  version = "0.15.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "godevccu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xVWKnE1YbF99/XgsCnqWK4HNfm6YJgc09M/kZLVxhqk=";
+    hash = "sha256-TlQ35eH+7lYmurHv/p1XlRMNkpOaDaIXX6/4M2lMVO8=";
   };
 
-  vendorHash = null;
+  vendorHash = "sha256-xX+cl3EwBvAsJuZLR1Pv+gH2AsoICkKvKM9tco/QamA=";
 
   passthru.updateScript = nix-update-script { };
 
