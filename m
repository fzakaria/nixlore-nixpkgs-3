From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.aioguardian: substituteInPlace -> pythonRelaxBuildSystem for poetry-core
Date: Sun, 27 Dec 2026 01:20:34 +0000
Message-ID: <607841.patch.f4f4c4b23c31@nixpkgs.nixlore.dev>
In-Reply-To: <607841@nixpkgs.nixlore.dev>
References: <607841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607841/commits/f4f4c4b23c31f6b360e4cee2d17282bffdf8ec61
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioguardian/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aioguardian/default.nix b/pkgs/development/python-modules/aioguardian/default.nix
index 2527a31b9eea..070ff46a1b51 100644
--- a/pkgs/development/python-modules/aioguardian/default.nix
+++ b/pkgs/development/python-modules/aioguardian/default.nix
@@ -27,10 +27,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-55jMGJ4pRMjvSAYsXIclzzMcz+PqS/334Fd7hoY8YTk=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail poetry-core==2.0.1 poetry-core
-  '';
+  pythonRelaxBuildSystem = [ "poetry-core" ];
 
   pythonRelaxDeps = [
     "asyncio_dgram"
