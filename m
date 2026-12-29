From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.open-webui: fix test
Date: Tue, 29 Dec 2026 14:32:57 +0000
Message-ID: <608950.patch.c461faa0b83b@nixpkgs.nixlore.dev>
In-Reply-To: <608950@nixpkgs.nixlore.dev>
References: <608950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608950/commits/c461faa0b83b3aca099bc649325b6ecd82705b12
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use overlay when specifying optional deps
---
 pkgs/by-name/op/open-webui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 07116afc69f6..054e7218d9f6 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -199,7 +199,7 @@ python3Packages'.buildPythonApplication (finalAttrs: {
     ++ sqlalchemy.optional-dependencies.asyncio
     ++ starsessions.optional-dependencies.redis;
 
-  optional-dependencies = with python3Packages; {
+  optional-dependencies = with python3Packages'; {
     postgres = [
       pgvector
       psycopg2-binary
