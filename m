From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] libcircle: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:59:06 +0000
Message-ID: <605516.patch.26b9a813d552@nixpkgs.nixlore.dev>
In-Reply-To: <605516@nixpkgs.nixlore.dev>
References: <605516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605516/commits/26b9a813d552f8096ebea7f0b4d165480da9ba66
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libcircle/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libcircle/package.nix b/pkgs/by-name/li/libcircle/package.nix
index b6291c45b070..dcdb11cc2bb3 100644
--- a/pkgs/by-name/li/libcircle/package.nix
+++ b/pkgs/by-name/li/libcircle/package.nix
@@ -23,8 +23,12 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
+    mpi # For mpicc
     pkg-config
   ];
 
