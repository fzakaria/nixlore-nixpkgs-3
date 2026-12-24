From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.price-parser: use nix-update-script
Date: Thu, 24 Dec 2026 00:32:23 +0000
Message-ID: <606717.patch.6b807cccea2f@nixpkgs.nixlore.dev>
In-Reply-To: <606717@nixpkgs.nixlore.dev>
References: <606717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606717/commits/6b807cccea2f263a381297d512aba423a1eac582
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/development/python-modules/price-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/price-parser/default.nix b/pkgs/development/python-modules/price-parser/default.nix
index 5183b8b9d9a4..acbd6f37d333 100644
--- a/pkgs/development/python-modules/price-parser/default.nix
+++ b/pkgs/development/python-modules/price-parser/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
-  gitUpdater,
+  nix-update-script,
   pytestCheckHook,
   pytest-cov-stub,
   attrs,
@@ -32,7 +32,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "price_parser" ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Extract price amount and currency symbol from a raw text string";
