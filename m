From: "mamueller" <markus.mueller.1.g@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] Update pkgs/development/python-modules/netcdf4/default.nix
Date: Fri, 23 Aug 2019 12:23:33 +0000
Message-ID: <67338.patch.6d5943da737e@nixpkgs.nixlore.dev>
In-Reply-To: <67338@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338/commits/6d5943da737e0945f3a83dcc3b329f9db497afcc
X-GitHub-Login: mamueller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/development/python-modules/netcdf4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
index 72417c2fe789..4d2818259a2d 100644
--- a/pkgs/development/python-modules/netcdf4/default.nix
+++ b/pkgs/development/python-modules/netcdf4/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     hdf5
     curl
     libjpeg
-  ] ++ (if mpiSupport then [mpi4py mpi openssh] else []);
+  ] ++ lib.optionals mpiSupport [mpi4py mpi openssh];
 
   #patches=[./skipDapTest.patch];
 
