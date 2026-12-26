From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] appdaemon: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:33:28 +0000
Message-ID: <607736.patch.18a2f26069cd@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/18a2f26069cdb560479f7d6e33da2f999363926f
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/appdaemon/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ap/appdaemon/package.nix b/pkgs/by-name/ap/appdaemon/package.nix
index ebebb18a78e8..4879aa333039 100644
--- a/pkgs/by-name/ap/appdaemon/package.nix
+++ b/pkgs/by-name/ap/appdaemon/package.nix
@@ -17,10 +17,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-kqKXSTbVH0/RFEgRjSsIApvNZtnMQZXXMdsL1oiw5FE=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.26,<0.13.0" "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ python3Packages.uv-build ];
 
