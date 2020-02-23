From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poetry: Fix build with Python 3.8
Date: Sun, 23 Feb 2020 09:15:18 +0000
Message-ID: <80880.patch.8f5b5baed7eb@nixpkgs.nixlore.dev>
In-Reply-To: <80880@nixpkgs.nixlore.dev>
References: <80880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80880/commits/8f5b5baed7eb09aa84e09bffb33a437e90186ba7
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/poetry/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/tools/poetry/default.nix b/pkgs/development/tools/poetry/default.nix
index 1517e53f219c..5035677beb00 100644
--- a/pkgs/development/tools/poetry/default.nix
+++ b/pkgs/development/tools/poetry/default.nix
@@ -8,6 +8,12 @@ poetry2nix.mkPoetryApplication {
   pyproject = ./pyproject.toml;
   poetrylock = ./poetry.lock;
 
+  overrides = [ (poetry2nix.defaultPoetryOverrides.overrideOverlay (self: super: {
+    # Needed because poetry2nix currently doesn't handle pyproject.toml python bounds
+    # See https://github.com/nix-community/poetry2nix/issues/50
+    importlib-metadata = if python.pythonOlder "3.8" then super.importlib-metadata else null;
+  }))];
+
   src = fetchFromGitHub (lib.importJSON ./src.json);
 
   # "Vendor" dependencies (for build-system support)
