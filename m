From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python3Packages.py-key-value-aio: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Mon, 28 Dec 2026 03:20:06 +0000
Message-ID: <608326.patch.69d5b30cb337@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/69d5b30cb337881f59d19d2d014b51c0bb43453b
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/py-key-value-aio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/py-key-value-aio/default.nix b/pkgs/development/python-modules/py-key-value-aio/default.nix
index 01ff2d2fd7ef..6df67323ccfe 100644
--- a/pkgs/development/python-modules/py-key-value-aio/default.nix
+++ b/pkgs/development/python-modules/py-key-value-aio/default.nix
@@ -76,11 +76,11 @@ buildPythonPackage (finalAttrs: {
       --replace-fail \
         '"-n=auto",' "" \
       --replace-fail \
-        '"--dist=loadfile",' "" \
-      --replace-fail \
-        "uv_build>=0.11.4,<0.12" uv_build
+        '"--dist=loadfile",' ""
   '';
 
+  pythonRelaxBuildSystem = [ "uv_build" ];
+
   build-system = [
     uv-build
   ];
