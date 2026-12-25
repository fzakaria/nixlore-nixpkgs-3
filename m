From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] freeglut: enable strictDeps
Date: Fri, 25 Dec 2026 20:55:43 +0000
Message-ID: <607390.patch.7fbb94feac7b@nixpkgs.nixlore.dev>
In-Reply-To: <607390@nixpkgs.nixlore.dev>
References: <607390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607390/commits/7fbb94feac7b2b56403fe68f289a44f15730511e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freeglut/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fr/freeglut/package.nix b/pkgs/by-name/fr/freeglut/package.nix
index 047ff3810142..5ebfd6c962d7 100644
--- a/pkgs/by-name/fr/freeglut/package.nix
+++ b/pkgs/by-name/fr/freeglut/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
   ];
 
+  strictDeps = true;
+
   cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     "-DOPENGL_INCLUDE_DIR=${lib.getInclude libGLX}/include"
     "-DOPENGL_gl_LIBRARY:FILEPATH=${lib.getLib libGLX}/lib/libGL.dylib"
