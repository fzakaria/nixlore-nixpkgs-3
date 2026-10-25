From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3Packages.django-bootstrap4: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sun, 25 Oct 2026 06:38:12 +0000
Message-ID: <578642.patch.3a92954c1ccb@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/3a92954c1ccbd9eba431f3ddf920a0b9767235ef
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/django-bootstrap4/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-bootstrap4/default.nix b/pkgs/development/python-modules/django-bootstrap4/default.nix
index 3bcda9bea819..9727a7acfe63 100644
--- a/pkgs/development/python-modules/django-bootstrap4/default.nix
+++ b/pkgs/development/python-modules/django-bootstrap4/default.nix
@@ -29,10 +29,7 @@ buildPythonPackage rec {
     hash = "sha256-+Kp0vuJ+36kF3FvBHyyNpgQpsCEQPnyvBjITeP+Dc6M=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.6,<0.13.0" uv_build
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ uv-build ];
 
