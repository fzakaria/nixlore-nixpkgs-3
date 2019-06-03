From: "Daniel Akhterov" <akhterovd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add rusty-tags entry into top-level packages
Date: Mon, 03 Jun 2019 01:22:12 +0000
Message-ID: <62557.patch.31f119e8b427@nixpkgs.nixlore.dev>
In-Reply-To: <62557@nixpkgs.nixlore.dev>
References: <62557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62557/commits/31f119e8b4276bb17cbe462c186fd14d05212afc
X-GitHub-Login: janaakhterov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/rusty-tags/default.nix | 3 +--
 pkgs/top-level/all-packages.nix                    | 1 +
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/rusty-tags/default.nix b/pkgs/development/tools/misc/rusty-tags/default.nix
index cb9a74d1b4d7..da6b3fa3dc46 100644
--- a/pkgs/development/tools/misc/rusty-tags/default.nix
+++ b/pkgs/development/tools/misc/rusty-tags/default.nix
@@ -1,5 +1,4 @@
-/* { lib, rustPlatform, fetchFromGitHub }: */
-with import <nixpkgs> {};
+{ lib, rustPlatform, fetchFromGitHub }:
 
 rustPlatform.buildRustPackage rec {
   name = "rusty-tags-${version}";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6246cc4a5fb5..08212f9a9bd8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24155,4 +24155,5 @@ in
 
   bemenu = callPackage ../applications/misc/bemenu { };
 
+  rusty-tags = callPackage ../development/tools/misc/rusty-tags { };
 }
