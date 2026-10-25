From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python3Packages.samsung-exlink: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sun, 25 Oct 2026 06:39:34 +0000
Message-ID: <578642.patch.d5626846e335@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/d5626846e3353e8cb4cc38781ae66c62fd2ff0b3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/samsung-exlink/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/samsung-exlink/default.nix b/pkgs/development/python-modules/samsung-exlink/default.nix
index 32275d2a48dc..f1241cc3ad94 100644
--- a/pkgs/development/python-modules/samsung-exlink/default.nix
+++ b/pkgs/development/python-modules/samsung-exlink/default.nix
@@ -22,10 +22,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-TURxefpsWB6nqU9smQBIU2STlZBLdAaZ3Fs4WGLPlMA=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.8.4,<0.9.0" "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
