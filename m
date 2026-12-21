From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] hp2p: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:25:11 +0000
Message-ID: <605533.patch.c36714e8e36f@nixpkgs.nixlore.dev>
In-Reply-To: <605533@nixpkgs.nixlore.dev>
References: <605533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605533/commits/c36714e8e36f83e67c9dc9afe535fdfb357fb0f5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/hp/hp2p/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/hp/hp2p/package.nix b/pkgs/by-name/hp/hp2p/package.nix
index 62d5179b8828..e1985c056524 100644
--- a/pkgs/by-name/hp/hp2p/package.nix
+++ b/pkgs/by-name/hp/hp2p/package.nix
@@ -21,9 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   enableParallelBuilding = true;
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     autoconf
     automake
+    mpi # mpicc and mpic++
     python3Packages.wrapPython
   ];
   buildInputs = [
