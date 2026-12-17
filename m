From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianherediajr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flann: disable parallel checking
Date: Thu, 17 Dec 2026 22:46:22 +0000
Message-ID: <603982.patch.ed21cff7c997@nixpkgs.nixlore.dev>
In-Reply-To: <603982@nixpkgs.nixlore.dev>
References: <603982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603982/commits/ed21cff7c997641705f0570180d01860b6db633f
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test executables open shared HDF5 datasets for writing and use the
same temporary index file. Running them concurrently causes lock
failures and corrupts saved indexes.

Assisted-by: GPT-6.3 Astra
---
 pkgs/by-name/fl/flann/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fl/flann/package.nix b/pkgs/by-name/fl/flann/package.nix
index c778802f06f9..11718c78bde1 100644
--- a/pkgs/by-name/fl/flann/package.nix
+++ b/pkgs/by-name/fl/flann/package.nix
@@ -104,6 +104,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
+  # Tests share writable HDF5 datasets and a saved index file.
+  enableParallelChecking = false;
 
   # 'tests' target builds test, 'test' target runs them
   postBuild = lib.optionalString finalAttrs.finalPackage.doCheck ''
