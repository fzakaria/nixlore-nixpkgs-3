From: "mamueller" <markus.mueller.1.g@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] Update pkgs/development/python-modules/netcdf4/default.nix
Date: Fri, 23 Aug 2019 12:23:27 +0000
Message-ID: <67338.patch.af62f8746608@nixpkgs.nixlore.dev>
In-Reply-To: <67338@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338/commits/af62f87466084f4e66eb0c5537712c3316aa4319
X-GitHub-Login: mamueller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/development/python-modules/netcdf4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
index d23873459b37..a33cb759ea6a 100644
--- a/pkgs/development/python-modules/netcdf4/default.nix
+++ b/pkgs/development/python-modules/netcdf4/default.nix
@@ -40,7 +40,7 @@ in
 
     patches=[./skipDapTest.patch];
   
-    preBuild= if mpiSupport then ''
+    makeFlags = lib.optionals mpiSupport [ "CC=mpicc" "CXX=mpicxx" ];
       makeFlagsArray+=( CC=mpicc CXX=mpicxx )
     '' else "";
 
