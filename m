From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] openmpi: remove set-by-default options
Date: Mon, 10 Feb 2020 22:31:18 +0000
Message-ID: <79771.patch.245ee731fbf6@nixpkgs.nixlore.dev>
In-Reply-To: <79771@nixpkgs.nixlore.dev>
References: <79771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79771/commits/245ee731fbf6a40f7c0d1fdc39c0826ee47b55f3
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openmpi/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
index 2114b1a60be4..aa2e18e150ec 100644
--- a/pkgs/development/libraries/openmpi/default.nix
+++ b/pkgs/development/libraries/openmpi/default.nix
@@ -7,9 +7,6 @@
 # Enable the Sun Grid Engine bindings
 , enableSGE ? false
 
-# Enable the SLURM bindings
-, enableSLURM ? false
-
 # Pass PATH/LD_LIBRARY_PATH to point to current mpirun by default
 , enablePrefix ? false
 }:
@@ -66,13 +63,11 @@ in stdenv.mkDerivation rec {
     "--with-ofi=${libfabric}"
     "--with-pmi=${pmix}"
     "--with-pmix=${pmix} --enable-install-libpmix"
-    "--with-verbs=${rdma-core}"
     "--with-ucx=${ucx}"
     ]
     ++ lib.optional (!cudaSupport) "--disable-mca-dso"
     ++ lib.optional isLinux  "--with-libnl=${libnl.dev}"
     ++ lib.optional enableSGE "--with-sge"
-    ++ lib.optional enableSLURM "--with-slurm"
     ++ lib.optional enablePrefix "--enable-mpirun-prefix-by-default"
     ++ lib.optionals cudaSupport [ "--with-cuda=${cudatoolkit_joined}" "--enable-dlopen" ]
     ;
