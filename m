From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] moving exports to their own variables
Date: Tue, 19 Sep 2017 21:13:04 +0000
Message-ID: <29577.patch.bfba67960633@nixpkgs.nixlore.dev>
In-Reply-To: <29577@nixpkgs.nixlore.dev>
References: <29577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29577/commits/bfba67960633bff8371856fa1997e36ac32e0097
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/icinga2/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/icinga2/default.nix b/pkgs/servers/monitoring/icinga2/default.nix
index d6e50d0d657a..46c459ccc64e 100644
--- a/pkgs/servers/monitoring/icinga2/default.nix
+++ b/pkgs/servers/monitoring/icinga2/default.nix
@@ -15,10 +15,8 @@ stdenv.mkDerivation rec {
      "-DICINGA2_PLUGINDIR=plugins"
   ];
 
-  preConfigure = ''
-    export MYSQL_INCLUDE_DIR=${mysql}/include/mysql
-    export ICINGA2_RUNDIR=/run/icinga2
-  '';
+  MYSQL_INCLUDE_DIR="${mysql}/include/mysql";
+  ICINGA2_RUNDIR="/run/icinga2";
 
   buildInputs = [ boost yajl openssl mysql postgresql ];
   nativeBuildInputs = [ cmake flex bison ];
