From: "Gene Liverman" <gene@technicalissues.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] immich-kiosk: add nixosTests to passthru.tests
Date: Thu, 24 Dec 2026 15:56:47 +0000
Message-ID: <606961.patch.e34c2cf05e4e@nixpkgs.nixlore.dev>
In-Reply-To: <606961@nixpkgs.nixlore.dev>
References: <606961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606961/commits/e34c2cf05e4e1577782b37c05bca5f109c6604ec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit aa66b7d74feadf17942738359f6fd0873b4c332c)
---
 pkgs/by-name/im/immich-kiosk/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/im/immich-kiosk/package.nix b/pkgs/by-name/im/immich-kiosk/package.nix
index b6f7199d616d..320c6ff8b777 100644
--- a/pkgs/by-name/im/immich-kiosk/package.nix
+++ b/pkgs/by-name/im/immich-kiosk/package.nix
@@ -6,6 +6,7 @@
   fetchNpmDeps,
   npmHooks,
   go-task,
+  nixosTests,
 }:
 
 buildGo127Module rec {
@@ -69,6 +70,8 @@ buildGo127Module rec {
   # Tests require network access to an Immich server
   doCheck = false;
 
+  passthru.tests = { inherit (nixosTests) immich-kiosk; };
+
   meta = {
     description = "Lightweight slideshow for running on kiosk devices and browsers that uses Immich as a data source";
     longDescription = ''
