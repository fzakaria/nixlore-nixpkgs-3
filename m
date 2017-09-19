From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] icinga2: cmake, flex, bison to native build inputs
Date: Tue, 19 Sep 2017 21:13:03 +0000
Message-ID: <29577.patch.551e8483683c@nixpkgs.nixlore.dev>
In-Reply-To: <29577@nixpkgs.nixlore.dev>
References: <29577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29577/commits/551e8483683ca5a94be79ad431a2d0310de256fe
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/icinga2.nix | 1 +
 pkgs/servers/monitoring/icinga2/default.nix   | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/icinga2.nix b/nixos/modules/services/monitoring/icinga2.nix
index 0d743bd7c8a8..fc47c182948f 100644
--- a/nixos/modules/services/monitoring/icinga2.nix
+++ b/nixos/modules/services/monitoring/icinga2.nix
@@ -73,6 +73,7 @@ in {
         TimeoutStartSec="30m";
         RuntimeDirectory = "icinga2";
       };
+      path = [ pkgs.glibc ];
     };
   };
 }
diff --git a/pkgs/servers/monitoring/icinga2/default.nix b/pkgs/servers/monitoring/icinga2/default.nix
index d994512f56d1..d6e50d0d657a 100644
--- a/pkgs/servers/monitoring/icinga2/default.nix
+++ b/pkgs/servers/monitoring/icinga2/default.nix
@@ -17,9 +17,11 @@ stdenv.mkDerivation rec {
 
   preConfigure = ''
     export MYSQL_INCLUDE_DIR=${mysql}/include/mysql
+    export ICINGA2_RUNDIR=/run/icinga2
   '';
 
-  buildInputs = [ cmake boost yajl openssl flex bison mysql postgresql ];
+  buildInputs = [ boost yajl openssl mysql postgresql ];
+  nativeBuildInputs = [ cmake flex bison ];
 
   meta = with stdenv.lib; {
     description = "Open source monitoring system";
