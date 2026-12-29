From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gildas: move env variable into env
Date: Tue, 29 Dec 2026 21:01:31 +0000
Message-ID: <609111.patch.9a910a8d9e99@nixpkgs.nixlore.dev>
In-Reply-To: <609111@nixpkgs.nixlore.dev>
References: <609111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609111/commits/9a910a8d9e99c9c63607081f43f99165f020b8c7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gildas/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gildas/package.nix b/pkgs/by-name/gi/gildas/package.nix
index 1431a39400c0..94000ee3dc74 100644
--- a/pkgs/by-name/gi/gildas/package.nix
+++ b/pkgs/by-name/gi/gildas/package.nix
@@ -58,10 +58,12 @@ stdenv.mkDerivation (finalAttrs: {
     ncurses
   ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-unused-command-line-argument";
+  env = {
+    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-unused-command-line-argument";
 
-  # Workaround for https://github.com/NixOS/nixpkgs/issues/304528
-  CPP = if stdenv.hostPlatform.isDarwin then "${gfortran.outPath}/bin/cpp" else "cpp";
+    # Workaround for https://github.com/NixOS/nixpkgs/issues/304528
+    CPP = if stdenv.hostPlatform.isDarwin then "${gfortran.outPath}/bin/cpp" else "cpp";
+  };
 
   configurePhase = ''
     runHook preConfigure
