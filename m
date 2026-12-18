From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python3Packages.aioguardian: substituteInPlace -> pythonRelaxBuildSystem for poetry-core
Date: Fri, 18 Dec 2026 23:03:37 +0000
Message-ID: <604439.patch.947f486982e4@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/947f486982e488e2246ea3323cb7f97e66932f1b
X-GitHub-Login: Merded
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
