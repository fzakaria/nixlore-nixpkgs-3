From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] getsploit: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:33:30 +0000
Message-ID: <607736.patch.b4fa81481658@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/b4fa81481658da2109be6654c61d8f04c0336b6b
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/getsploit/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ge/getsploit/package.nix b/pkgs/by-name/ge/getsploit/package.nix
index 3a313b42c0bb..b0525831cce2 100644
--- a/pkgs/by-name/ge/getsploit/package.nix
+++ b/pkgs/by-name/ge/getsploit/package.nix
@@ -18,10 +18,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-7rmSy5byVFYa8SPmdzS+eux6IPEgxKp3VOXOQGgCRjU=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.11.29,<0.12" "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   pythonRelaxDeps = [ "rich" ];
 
