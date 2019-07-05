From: "Charlie Dyson" <charlie@charliedyson.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: #64340 building python wheels in non-standard store
Date: Fri, 05 Jul 2019 19:47:07 +0000
Message-ID: <64351.patch.7e2c07f6cb62@nixpkgs.nixlore.dev>
In-Reply-To: <64351@nixpkgs.nixlore.dev>
References: <64351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64351/commits/7e2c07f6cb62c92d09fd8e48f0b2bb5bfbb9830c
X-GitHub-Login: cdyson37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/build-python-package-wheel.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/build-python-package-wheel.nix b/pkgs/development/interpreters/python/build-python-package-wheel.nix
index 7be0a4c304a3..e3c4e13c0e2d 100644
--- a/pkgs/development/interpreters/python/build-python-package-wheel.nix
+++ b/pkgs/development/interpreters/python/build-python-package-wheel.nix
@@ -8,7 +8,7 @@
 attrs // {
   unpackPhase = ''
     mkdir dist
-    cp $src dist/"''${src#*-}"
+    cp "$src" "dist/$(stripHash "$src")"
   '';
 
   # Wheels are pre-compiled
