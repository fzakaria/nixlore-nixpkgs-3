From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch-remat: 0.2.2 -> 0.2.3
Date: Fri, 18 Dec 2026 04:09:30 +0000
Message-ID: <604057.patch.8899158e78b3@nixpkgs.nixlore.dev>
In-Reply-To: <604057@nixpkgs.nixlore.dev>
References: <604057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604057/commits/8899158e78b3cdc0ea920b1a4fb6c059457e1a74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch-remat/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/torch-remat/default.nix b/pkgs/development/python-modules/torch-remat/default.nix
index 611031081eb4..fc0c13269aa1 100644
--- a/pkgs/development/python-modules/torch-remat/default.nix
+++ b/pkgs/development/python-modules/torch-remat/default.nix
@@ -16,17 +16,17 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "torch-remat";
-  version = "0.2.2";
+  version = "0.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meta-pytorch";
     repo = "remat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bUonwvGPaCJ29YxokoCTn8zSxcAxmxyQMeFtoAhC99s=";
+    hash = "sha256-nUSVWDc9TKNRwm8bttF4fk8bLYgDKDFjwjlqJFFyp6Q=";
   };
 
-  # The version was not bumped in pyproject.toml for the v0.2.2 tag
+  # The version was not bumped in pyproject.toml for the v0.2.3 tag
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail \
