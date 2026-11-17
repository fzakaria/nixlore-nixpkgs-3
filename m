From: "Twan" <1204923+tcoenraad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pgbackrest: 2.60.1 -> 2.60.2
Date: Tue, 17 Nov 2026 08:06:41 +0000
Message-ID: <589381.patch.961da838dd87@nixpkgs.nixlore.dev>
In-Reply-To: <589381@nixpkgs.nixlore.dev>
References: <589381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589381/commits/961da838dd87862c494690e2da2d286d72f061da
X-GitHub-Login: tcoenraad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pgbackrest/pgbackrest/releases/tag/release%2F2.60.2

Fixes the archive-async regression from 2.59.0 with several repositories
(pgbackrest/pgbackrest#2927).

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/pg/pgbackrest/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgbackrest/package.nix b/pkgs/by-name/pg/pgbackrest/package.nix
index 64d92d08addd..8e2a9e3052b9 100644
--- a/pkgs/by-name/pg/pgbackrest/package.nix
+++ b/pkgs/by-name/pg/pgbackrest/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pgbackrest";
-  version = "2.60.1";
+  version = "2.60.2";
 
   src = fetchFromGitHub {
     owner = "pgbackrest";
     repo = "pgbackrest";
     tag = "release/${finalAttrs.version}";
-    hash = "sha256-F/BAvdmUhXavvj75IY7lN+WhK4o4WwSH5wrDOsYHQcw=";
+    hash = "sha256-wIu8rKAIP2CM/UNLapOQLSwllrrEs1UTyHf+9cinZac=";
   };
 
   strictDeps = true;
