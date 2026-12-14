From: "Kenji Berthold" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] cosmic-screenshot: remove pkg-config
Date: Mon, 14 Dec 2026 17:54:42 +0000
Message-ID: <602412.patch.6be0dcb8edb0@nixpkgs.nixlore.dev>
In-Reply-To: <602412@nixpkgs.nixlore.dev>
References: <602412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602412/commits/6be0dcb8edb0da00d0f0c3cc31a810c9c0f380ef
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-screenshot/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-screenshot/package.nix b/pkgs/by-name/co/cosmic-screenshot/package.nix
index 95638fa6bb30..2597de00df25 100644
--- a/pkgs/by-name/co/cosmic-screenshot/package.nix
+++ b/pkgs/by-name/co/cosmic-screenshot/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   rustPlatform,
   just,
-  pkg-config,
   nixosTests,
   nix-update-script,
 }:
@@ -28,7 +27,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     just
-    pkg-config
   ];
 
   dontUseJustBuild = true;
