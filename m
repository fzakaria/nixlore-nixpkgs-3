From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] poetry: Remove importlib-metadata override
Date: Mon, 24 Feb 2020 13:41:09 +0000
Message-ID: <80958.patch.48e4304adf59@nixpkgs.nixlore.dev>
In-Reply-To: <80958@nixpkgs.nixlore.dev>
References: <80958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80958/commits/48e4304adf59fa65d73abfdecaef4ef094ed29bd
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This workaround is no longer required as the bug requiring it has been
fixed in poetry2nix.
---
 pkgs/development/tools/poetry/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/tools/poetry/default.nix b/pkgs/development/tools/poetry/default.nix
index 5035677beb00..1517e53f219c 100644
--- a/pkgs/development/tools/poetry/default.nix
+++ b/pkgs/development/tools/poetry/default.nix
@@ -8,12 +8,6 @@ poetry2nix.mkPoetryApplication {
   pyproject = ./pyproject.toml;
   poetrylock = ./poetry.lock;
 
-  overrides = [ (poetry2nix.defaultPoetryOverrides.overrideOverlay (self: super: {
-    # Needed because poetry2nix currently doesn't handle pyproject.toml python bounds
-    # See https://github.com/nix-community/poetry2nix/issues/50
-    importlib-metadata = if python.pythonOlder "3.8" then super.importlib-metadata else null;
-  }))];
-
   src = fetchFromGitHub (lib.importJSON ./src.json);
 
   # "Vendor" dependencies (for build-system support)
