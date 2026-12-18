From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] python3Packages.python-melcloud: substituteInPlace -> pythonRelaxBuildSystem for poetry-core
Date: Fri, 18 Dec 2026 23:03:38 +0000
Message-ID: <604439.patch.9d7055545d7a@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/9d7055545d7abad9662112acf8db7b60038bb6c0
X-GitHub-Login: Merded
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
