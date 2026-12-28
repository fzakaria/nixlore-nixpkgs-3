From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python3Packages.wtforms-htmx: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Mon, 28 Dec 2026 03:20:06 +0000
Message-ID: <608326.patch.b57b1be10672@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/b57b1be106723802657a86bbb3316b4156eba022
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228032006.BErBTZy1fxzmMgGN-H5-6iqUShjWyH_Z5YCB86TNLFg@z>

---
 pkgs/development/python-modules/wtforms-htmx/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/wtforms-htmx/default.nix b/pkgs/development/python-modules/wtforms-htmx/default.nix
index f526989b338e..ac375ccea9b1 100644
--- a/pkgs/development/python-modules/wtforms-htmx/default.nix
+++ b/pkgs/development/python-modules/wtforms-htmx/default.nix
@@ -22,10 +22,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-c5xgkMHDoP61MhfStBHqBAyi4W6AKy31in2RHK8LeXQ=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.13.1,<0.14' 'uv_build'
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [
     uv-build
