From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.python-melcloud: substituteInPlace -> pythonRelaxBuildSystem for poetry-core
Date: Sun, 27 Dec 2026 01:20:35 +0000
Message-ID: <607841.patch.d9ec682c5ace@nixpkgs.nixlore.dev>
In-Reply-To: <607841@nixpkgs.nixlore.dev>
References: <607841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607841/commits/d9ec682c5acee8baf83da9f677ef00e4a7c744bf
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-melcloud/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-melcloud/default.nix b/pkgs/development/python-modules/python-melcloud/default.nix
index e1eb073a32c9..abdf7a3f9097 100644
--- a/pkgs/development/python-modules/python-melcloud/default.nix
+++ b/pkgs/development/python-modules/python-melcloud/default.nix
@@ -26,10 +26,7 @@ buildPythonPackage rec {
     hash = "sha256-i0/Ra5V3W/TOW+wRZZfKXuGtJTJeHqs+tPuS6KBZasE=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "poetry-core>=1.5,<2.0" poetry-core
-  '';
+  pythonRelaxBuildSystem = [ "poetry-core" ];
 
   nativeBuildInputs = [
     pyprojectVersionPatchHook
