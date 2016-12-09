From: "Josef Kemetmueller" <josef.kemetmueller@zamg.ac.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openblas: Fix build issue when inside VM and CPU is undetected
Date: Fri, 09 Dec 2016 09:46:19 +0000
Message-ID: <21016.patch.e7611224c237@nixpkgs.nixlore.dev>
In-Reply-To: <21016@nixpkgs.nixlore.dev>
References: <21016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21016/commits/e7611224c2371d5c187a9070a4df3ee6f61634a7
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The local build of openblas fails when the CPU is not detected. This
happens even though the DYNAMIC_ARCH flag is set. We circumvent this the
same way it is done in the OpenBLAS .travis.yml
https://github.com/xianyi/OpenBLAS/blob/master/.travis.yml
and set both the DYNAMIC_ARCH and the TARGET flag.
I opened an issue upstream:
https://github.com/xianyi/OpenBLAS/issues/1027
---
 pkgs/development/libraries/science/math/openblas/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index e0e8c2686296..608625196e3c 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -18,6 +18,7 @@ let local = config.openblas.preferLocalBuild or false;
     genericFlags =
       [ "DYNAMIC_ARCH=${if stdenv.system == "armv7l-linux" then "0" else "1"}"
         "NUM_THREADS=64"
+        "TARGET=NEHALEM" # To fix undetected CPU problem when compiling inside VM
       ];
     localFlags = config.openblas.flags or
       optionals (hasAttr "target" config.openblas) [ "TARGET=${config.openblas.target}" ];
