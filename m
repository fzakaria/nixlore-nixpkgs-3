From: "Andy Dirnberger" <andy@dirnberger.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python36: fix version in identifier
Date: Fri, 29 Jun 2018 03:42:18 +0000
Message-ID: <42752.patch.780959ce8f51@nixpkgs.nixlore.dev>
In-Reply-To: <42752@nixpkgs.nixlore.dev>
References: <42752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42752/commits/780959ce8f517d6cc35c89908bf44cadd9fd8a90
X-GitHub-Login: dirn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/3.6/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/cpython/3.6/default.nix b/pkgs/development/interpreters/python/cpython/3.6/default.nix
index 5ee5c9179534..fc68aae1c045 100644
--- a/pkgs/development/interpreters/python/cpython/3.6/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.6/default.nix
@@ -207,7 +207,7 @@ in stdenv.mkDerivation {
     withPackages = import ../../with-packages.nix { inherit buildEnv pythonPackages;};
     pkgs = pythonPackages;
     isPy3 = true;
-    isPy35 = true;
+    isPy36 = true;
     is_py3k = true;  # deprecated
     interpreter = "${self}/bin/${executable}";
   };
