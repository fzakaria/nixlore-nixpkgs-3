From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python3Packages.ffmpeg-normalize: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:34:25 +0000
Message-ID: <607736.patch.ea3a3232a227@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/ea3a3232a2275244e5eab012f27c52b5a068c588
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ffmpeg-normalize/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ffmpeg-normalize/default.nix b/pkgs/development/python-modules/ffmpeg-normalize/default.nix
index ee9bbd1289fe..a12c8c5f424e 100644
--- a/pkgs/development/python-modules/ffmpeg-normalize/default.nix
+++ b/pkgs/development/python-modules/ffmpeg-normalize/default.nix
@@ -24,10 +24,7 @@ buildPythonPackage rec {
     hash = "sha256-KhkGBsuLMNtbo51M1ljIjn6OWSGQasEg2XoS1f1xpoo=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.8.14,<0.9.0" "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ uv-build ];
 
