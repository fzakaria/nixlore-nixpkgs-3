From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python3Packages.peewee-migrate: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:35:04 +0000
Message-ID: <607736.patch.65000c5ca6f6@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/65000c5ca6f68ba35d093495e164571a45425eb5
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/peewee-migrate/1.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/peewee-migrate/1.nix b/pkgs/development/python-modules/peewee-migrate/1.nix
index 5fac20c136bc..da818ae24608 100644
--- a/pkgs/development/python-modules/peewee-migrate/1.nix
+++ b/pkgs/development/python-modules/peewee-migrate/1.nix
@@ -29,11 +29,11 @@ buildPythonPackage rec {
 
   postPatch = ''
     sed -i '/addopts/d' pyproject.toml
-
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.10.2,<0.11.0" uv_build
   '';
 
+  pythonRelaxBuildSystem = [ "uv_build" ];
+
+
   nativeBuildInputs = [ uv-build ];
 
   propagatedBuildInputs = [
