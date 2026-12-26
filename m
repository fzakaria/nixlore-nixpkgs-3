From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python3Packages.peewee-migrate: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:35:05 +0000
Message-ID: <607736.patch.97d0e94449ea@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/97d0e94449ea67b6d79afd98dcf8b964964ab751
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/peewee-migrate/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/peewee-migrate/default.nix b/pkgs/development/python-modules/peewee-migrate/default.nix
index 043cb886666d..38c90671ab29 100644
--- a/pkgs/development/python-modules/peewee-migrate/default.nix
+++ b/pkgs/development/python-modules/peewee-migrate/default.nix
@@ -29,11 +29,10 @@ buildPythonPackage (finalAttrs: {
 
   postPatch = ''
     sed -i '/addopts/d' pyproject.toml
-
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.10.2,<0.11.0" uv_build
   '';
 
+  pythonRelaxBuildSystem = [ "uv_build" ];
+
   build-system = [ uv-build ];
 
   dependencies = [
