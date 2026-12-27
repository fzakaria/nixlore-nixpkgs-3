From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] better-adb-sync: fix pname to match dist metadata
Date: Sun, 27 Dec 2026 12:21:29 +0000
Message-ID: <608027.patch.c4973c503d8b@nixpkgs.nixlore.dev>
In-Reply-To: <608027@nixpkgs.nixlore.dev>
References: <608027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608027/commits/c4973c503d8b2d383d2fa01ab7dba06f72cb7d01
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream pyproject.toml defines project.name as "BetterADBSync" (normalized: "betteradbsync"), which caused pythonMetadataCheckPhase to fail looking for "better-adb-sync".

Part of #608011
---
 pkgs/by-name/be/better-adb-sync/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/better-adb-sync/package.nix b/pkgs/by-name/be/better-adb-sync/package.nix
index 69df6e9b4345..6d1cdf88f3b7 100644
--- a/pkgs/by-name/be/better-adb-sync/package.nix
+++ b/pkgs/by-name/be/better-adb-sync/package.nix
@@ -6,7 +6,7 @@
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "better-adb-sync";
+  pname = "betteradbsync";
   version = "1.4.0";
   pyproject = true;
 
