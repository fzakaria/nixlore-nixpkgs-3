From: "Alexandre Macabies" <Zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastapi: remove broken patch
Date: Tue, 18 Feb 2020 21:40:26 +0000
Message-ID: <80472.patch.59f79549190b@nixpkgs.nixlore.dev>
In-Reply-To: <80472@nixpkgs.nixlore.dev>
References: <80472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80472/commits/59f79549190b718349616846c64b5dbb8670f401
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream modified the revision pointed by the current tag (0.45.0) which broke the inline patch.

Pinning is not necessary anymore since upstream now specifies `"pydantic >=0.32.2,<2.0.0"`: https://github.com/tiangolo/fastapi/blob/0.45.0/pyproject.toml#L36
---
 pkgs/development/python-modules/fastapi/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index 75edf5dc424c..7f407470faf8 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -39,14 +39,6 @@ buildPythonPackage rec {
     aiosqlite
   ];
 
-  # starlette pinning kept in place due to 0.12.9 being a hard
-  # dependency luckily fastapi is currently the only dependent on
-  # starlette. Please remove pinning when possible
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "pydantic >=0.32.2,<=0.32.2" "pydantic"
-  '';
-
   checkPhase = ''
     pytest --ignore=tests/test_default_response_class.py
   '';
