From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python3Packages.mdformat-mkdocs: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sun, 25 Oct 2026 06:38:45 +0000
Message-ID: <578642.patch.aea8c0264f7d@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/aea8c0264f7d99f944922181972ff7534eb9e024
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mdformat-mkdocs/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mdformat-mkdocs/default.nix b/pkgs/development/python-modules/mdformat-mkdocs/default.nix
index 929096f9adf8..32ea094906c9 100644
--- a/pkgs/development/python-modules/mdformat-mkdocs/default.nix
+++ b/pkgs/development/python-modules/mdformat-mkdocs/default.nix
@@ -30,10 +30,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-d91XskyUFi7e/soC2fYN6FJUzOP8bZ+ZguLNNAxJC9c=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.10" "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [
     uv-build
