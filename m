From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sslstrip: relax twisted
Date: Thu, 31 Dec 2026 01:51:38 +0000
Message-ID: <609678.patch.5725e6736c28@nixpkgs.nixlore.dev>
In-Reply-To: <609678@nixpkgs.nixlore.dev>
References: <609678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609678/commits/5725e6736c28e8aded095f7e09baf6913153492a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sslstrip/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ss/sslstrip/package.nix b/pkgs/by-name/ss/sslstrip/package.nix
index 6f165fc5e11b..6b18561aaee7 100644
--- a/pkgs/by-name/ss/sslstrip/package.nix
+++ b/pkgs/by-name/ss/sslstrip/package.nix
@@ -21,7 +21,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       --replace-fail "uv_build==0.12.5" "uv_build"
   '';
 
-  pythonRelaxDeps = [ "brotli" ];
+  pythonRelaxDeps = [
+    "brotli"
+    "twisted"
+  ];
 
   build-system = with python3.pkgs; [ uv-build ];
 
