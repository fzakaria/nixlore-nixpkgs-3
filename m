From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] python3Packages.typing-validation: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Sun, 27 Dec 2026 00:29:46 +0000
Message-ID: <607828.patch.24f633d895c4@nixpkgs.nixlore.dev>
In-Reply-To: <607828@nixpkgs.nixlore.dev>
References: <607828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607828/commits/24f633d895c4a18a4856e88f4a9bac27c839c227
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/typing-validation/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/typing-validation/default.nix b/pkgs/development/python-modules/typing-validation/default.nix
index ce57f0f0e005..deca93c44c6b 100644
--- a/pkgs/development/python-modules/typing-validation/default.nix
+++ b/pkgs/development/python-modules/typing-validation/default.nix
@@ -28,10 +28,7 @@ buildPythonPackage rec {
     hash = "sha256-XtIXV56fvomUXdcKvLVIx24IQ/kTxpZccBljvjqKo6c=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "hatchling ==" "hatchling >="
-  '';
+  pythonRelaxBuildSystem = [ "hatchling" ];
 
   build-system = [
     hatchling
