From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.flask-wtforms-htmx: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sun, 25 Oct 2026 06:38:24 +0000
Message-ID: <578642.patch.dcc7c97befc4@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/dcc7c97befc4607791bae5e324f9bcc9eff2bc8c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-wtforms-htmx/default.nix            | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/flask-wtforms-htmx/default.nix b/pkgs/development/python-modules/flask-wtforms-htmx/default.nix
index 4cdedbb54c6b..b145e4d56949 100644
--- a/pkgs/development/python-modules/flask-wtforms-htmx/default.nix
+++ b/pkgs/development/python-modules/flask-wtforms-htmx/default.nix
@@ -23,10 +23,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-jxTNjmGkBDzYVNKXO7Y44wBfc8DHwgKg4FJ9kLvKE2Y=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.13.1,<0.14' 'uv_build'
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [
     uv-build
