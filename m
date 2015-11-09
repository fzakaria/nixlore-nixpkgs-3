From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openblas: accept arbitrary inputs
Date: Mon, 09 Nov 2015 19:02:38 +0000
Message-ID: <10928.patch.587f2a5983fe@nixpkgs.nixlore.dev>
In-Reply-To: <10928@nixpkgs.nixlore.dev>
References: <10928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10928/commits/587f2a5983fedbca13036dceb686befa0d4828a7
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in order to override version and source
---
 pkgs/development/libraries/science/math/openblas/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 6694399b8b93..b87a9087d3d1 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -2,6 +2,7 @@
 # Most packages depending on openblas expect integer width to match pointer width,
 # but some expect to use 32-bit integers always (for compatibility with reference BLAS).
 , blas64 ? null
+, ...
 }:
 
 with stdenv.lib;
