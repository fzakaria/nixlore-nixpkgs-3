From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pq-cli: remove redundant updateScript
Date: Sat, 26 Dec 2026 02:48:45 +0000
Message-ID: <607478.patch.db7b288764b3@nixpkgs.nixlore.dev>
In-Reply-To: <607478@nixpkgs.nixlore.dev>
References: <607478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607478/commits/db7b288764b35adae9643e6263ea7cdee2ea42c3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/pq/pq-cli/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/pq/pq-cli/package.nix b/pkgs/by-name/pq/pq-cli/package.nix
index e11f26c59d41..59d6391d9c7c 100644
--- a/pkgs/by-name/pq/pq-cli/package.nix
+++ b/pkgs/by-name/pq/pq-cli/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   python3Packages,
-  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -32,8 +31,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   # Python project is called pqcli
   dontCheckPythonMetadata = true;
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Progress Quest: the CLI edition";
     homepage = "https://github.com/rr-/pq-cli";
