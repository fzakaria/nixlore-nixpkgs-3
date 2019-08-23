From: "mamueller" <markus.mueller.1.g@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] Update pkgs/development/python-modules/netcdf4/default.nix
Date: Fri, 23 Aug 2019 12:23:32 +0000
Message-ID: <67338.patch.da6c4753ec7e@nixpkgs.nixlore.dev>
In-Reply-To: <67338@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338/commits/da6c4753ec7e06001d72311b81fbb8f4d5b9618e
X-GitHub-Login: mamueller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/development/python-modules/netcdf4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
index 1d9d2ee64f36..72417c2fe789 100644
--- a/pkgs/development/python-modules/netcdf4/default.nix
+++ b/pkgs/development/python-modules/netcdf4/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     sha256 = "2a3ca855848f4bbf07fac366da77a681fcead18c0a8813d91d46302f562dc3be";
   };
 
-  checkInputs = [ netcdf numpy ] ++(if mpiSupport then [ mpi4py openssh ] else []);
+  checkInputs = [ netcdf numpy ] ++ lib.optionals mpiSupport [ mpi4py openssh ];
 
   nativeBuildInputs = [
     cython 
