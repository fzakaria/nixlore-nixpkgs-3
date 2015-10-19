From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pkgs.hdf5-*: use appendToName for specialized derivations
Date: Mon, 19 Oct 2015 13:18:15 +0000
Message-ID: <10477.patch.9c3c4d8b2dc5@nixpkgs.nixlore.dev>
In-Reply-To: <10477@nixpkgs.nixlore.dev>
References: <10477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10477/commits/9c3c4d8b2dc5ba3aa998ba5b03d00b83324cd1ed
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3916505c7f88..0ce306769636 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1819,18 +1819,18 @@ let
     mpi = null;
   };
 
-  hdf5-mpi = hdf5.override {
+  hdf5-mpi = appendToName "mpi" (hdf5.override {
     szip = null;
     mpi = pkgs.openmpi;
-  };
+  });
 
-  hdf5-cpp = hdf5.override {
+  hdf5-cpp = appendToName "cpp" (hdf5.override {
     cpp = true;
-  };
+  });
 
-  hdf5-fortran = hdf5.override {
+  hdf5-fortran = appendToName "fortran" (hdf5.override {
     inherit gfortran;
-  };
+  });
 
   heimdall = callPackage ../tools/misc/heimdall { };
 
