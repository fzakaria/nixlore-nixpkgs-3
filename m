From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] coal: fix cmake for octomap v2
Date: Fri, 27 Nov 2026 20:22:28 +0000
Message-ID: <594333.patch.45c130ad80f8@nixpkgs.nixlore.dev>
In-Reply-To: <594333@nixpkgs.nixlore.dev>
References: <594333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594333/commits/45c130ad80f81ab9614aeae2dd66da8eae13628f
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coal/package.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coal/package.nix b/pkgs/by-name/co/coal/package.nix
index 98d764680a91..0f59a9ff4d88 100644
--- a/pkgs/by-name/co/coal/package.nix
+++ b/pkgs/by-name/co/coal/package.nix
@@ -5,6 +5,7 @@
   boost,
   eigen,
   jrl-cmakemodules,
+  llvmPackages,
   assimp,
   octomap,
   qhull,
@@ -22,6 +23,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-lCTybqJPP7CuqdACjzuiR/kufu6fJxKhpa71/Z3oWXA=";
   };
 
+  # fix octomap v2 support
+  # ref. https://github.com/coal-library/coal/issues/928
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "ADD_PROJECT_DEPENDENCY(octomap 1.8.0 PKG_CONFIG_REQUIRES \"octomap >= 1.8\")" \
+      "ADD_PROJECT_DEPENDENCY(octomap REQUIRED CONFIG)"
+
+    substituteInPlace src/CMakeLists.txt --replace-fail \
+      "TARGETS octomap" \
+      "TARGETS octomap::octomap"
+  '';
+
   strictDeps = true;
 
   nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs;
@@ -37,7 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     boost
     eigen
-  ];
+  ]
+  ++ lib.optional (stdenv.cc.isClang && octomap.passthru.enableOpenmp) llvmPackages.openmp;
 
   cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
     (lib.cmakeBool "COAL_BACKWARD_COMPATIBILITY_WITH_HPP_FCL" true)
