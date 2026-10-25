From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python3Packages.pytest-mysql: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sun, 25 Oct 2026 06:39:22 +0000
Message-ID: <578642.patch.2926b640bacf@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/2926b640bacf3c30196ad5395d755bb3119141b8
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-mysql/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-mysql/default.nix b/pkgs/development/python-modules/pytest-mysql/default.nix
index 2e7ec4da3cac..1b417a0425a2 100644
--- a/pkgs/development/python-modules/pytest-mysql/default.nix
+++ b/pkgs/development/python-modules/pytest-mysql/default.nix
@@ -21,10 +21,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-XmRu8lz2pIhOEsNT0DhD1Vypne1DkFL02KiVEsYb6Vk=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv-build>=0.12,<0.13" "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [
     uv-build
