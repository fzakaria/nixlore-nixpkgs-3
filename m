From: =?utf-8?q?Ga=C3=ABtan_Andr=C3=A9?= <g.andre@adveez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgres-bdr: first draft
Date: Thu, 10 Dec 2015 20:07:00 +0000
Message-ID: <11612.patch.b34ed1514750@nixpkgs.nixlore.dev>
In-Reply-To: <11612@nixpkgs.nixlore.dev>
References: <11612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11612/commits/b34ed1514750747addd9f87399f2d6b1a4f7ea86
X-GitHub-Login: rvlander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql-bdr/default.nix | 39 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  3 +-
 2 files changed, 41 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/sql/postgresql-bdr/default.nix

diff --git a/pkgs/servers/sql/postgresql-bdr/default.nix b/pkgs/servers/sql/postgresql-bdr/default.nix
new file mode 100644
index 000000000000..bd221fd5cb16
--- /dev/null
+++ b/pkgs/servers/sql/postgresql-bdr/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, lib, fetchurl, postgresql, readline, openssl, zlib }:
+
+stdenv.lib.overrideDerivation  postgresql (oldAttrs: rec {
+  name = "postgresql-bdr-9.4.5";
+
+  src = fetchurl {
+    url = "http://packages.2ndquadrant.com/postgresql-bdr94-2ndquadrant/tarballs/postgresql-bdr-9.4.5_bdr1.tar.bz2";
+    md5 = "1b43b8adf7f58d06d011d7e3488858c5";
+  };
+
+  bdr_src = fetchurl {
+    url = "http://packages.2ndquadrant.com/postgresql-bdr94-2ndquadrant/tarballs/bdr-0.9.3.tar.bz2";
+    md5 = "43689fd290be1ac80d9849832636500b";
+  };
+
+  postInstall = ''
+    cd ..
+    unpackFile ${bdr_src}
+    cd bdr-0.9.3
+    PATH=$out/bin:"$PATH" ./configure
+    make -j4 -s all
+    make -s install
+    # make check
+
+    # Prevent a retained dependency on gcc-wrapper.
+    substituteInPlace $out/lib/pgxs/src/Makefile.global --replace ${stdenv.cc}/bin/ld ld
+  '';
+
+  doCheck = true;
+
+  /*meta = with lib; {
+    homepage = "http://2ndquadrant.com/en-us/resources/bdr/";
+    description = "Multi-master logic replacation enabled postgresql variant.";
+    license = licenses.postgresql;
+  #  maintainers = [];
+    lib.platforms = platforms.unix;
+    lib.hydraPlatforms = platforms.linux;
+  };*/
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a88ed84b3fc0..cf8f08fb42dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8310,7 +8310,7 @@ let
   rubberband = callPackage ../development/libraries/rubberband {
     inherit (vamp) vampSDK;
   };
-  
+
   sad = callPackage ../applications/science/logic/sad { };
 
   sbc = callPackage ../development/libraries/sbc { };
@@ -9455,6 +9455,7 @@ let
     postgresql94;
 
   postgresql_jdbc = callPackage ../servers/sql/postgresql/jdbc { };
+  postgresql-bdr = callPackage ../servers/sql/postgresql-bdr { };
 
   prom2json = goPackages.prometheus.prom2json.bin // { outputs = [ "bin" ]; };
   prometheus = goPackages.prometheus.prometheus.bin // { outputs = [ "bin" ]; };
