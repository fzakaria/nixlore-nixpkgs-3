From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] python3Packages.peewee-migrate_1: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sun, 25 Oct 2026 06:39:02 +0000
Message-ID: <578642.patch.9f33c989a2c9@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/9f33c989a2c9f6ce6a3a86f544ec79b74922b77d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/peewee-migrate/1.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/peewee-migrate/1.nix b/pkgs/development/python-modules/peewee-migrate/1.nix
index 5fac20c136bc..55807dc75049 100644
--- a/pkgs/development/python-modules/peewee-migrate/1.nix
+++ b/pkgs/development/python-modules/peewee-migrate/1.nix
@@ -29,11 +29,10 @@ buildPythonPackage rec {
 
   postPatch = ''
     sed -i '/addopts/d' pyproject.toml
-
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.10.2,<0.11.0" uv_build
   '';
 
+  pythonRelaxBuildSystem = [ "uv_build" ];
+
   nativeBuildInputs = [ uv-build ];
 
   propagatedBuildInputs = [
