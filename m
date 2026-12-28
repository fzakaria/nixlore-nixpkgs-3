From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python3Packages.pytest-describe: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Mon, 28 Dec 2026 03:20:13 +0000
Message-ID: <608326.patch.965ae58a8c34@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/965ae58a8c34faa03980502e295785ed81433e27
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-describe/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-describe/default.nix b/pkgs/development/python-modules/pytest-describe/default.nix
index fcbfbd3f4be0..99418f1f0b52 100644
--- a/pkgs/development/python-modules/pytest-describe/default.nix
+++ b/pkgs/development/python-modules/pytest-describe/default.nix
@@ -28,10 +28,7 @@ buildPythonPackage {
     hash = "sha256-nvTINE3QtV2pCKD/aixYDSO2ryW1uYDv55FLOMP7Vlc=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.4,<0.10.0" uv_build
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ uv-build ];
 
