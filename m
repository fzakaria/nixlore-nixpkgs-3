From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] miniflux: unbreak
Date: Fri, 25 Dec 2026 20:55:07 +0000
Message-ID: <607388.patch.fcb93ed01414@nixpkgs.nixlore.dev>
In-Reply-To: <607388@nixpkgs.nixlore.dev>
References: <607388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607388/commits/fcb93ed0141451b668d22fc9ce909af716dfc884
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~
Building subPackage .
go: go.mod requires go >= 1.27.0 (running go 1.26.10; GOTOOLCHAIN=local)
~~~

Not-cherry-picked-because: build failure is unique to release-26.05
---
 pkgs/by-name/mi/miniflux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/miniflux/package.nix b/pkgs/by-name/mi/miniflux/package.nix
index 0924a217feba..5c288a616509 100644
--- a/pkgs/by-name/mi/miniflux/package.nix
+++ b/pkgs/by-name/mi/miniflux/package.nix
@@ -1,13 +1,13 @@
 {
   lib,
-  buildGo126Module,
+  buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
   nixosTests,
   nix-update-script,
 }:
 
-buildGo126Module (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "miniflux";
   version = "2.3.7";
 
