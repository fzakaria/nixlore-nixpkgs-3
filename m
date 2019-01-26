From: "Eamonn Coughlan" <eamonn+nix@rxd4.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfortivpn: fix pppd location after 0.8.0 upgrade
Date: Sat, 26 Jan 2019 16:12:43 +0000
Message-ID: <54629.patch.0a27d6dddb70@nixpkgs.nixlore.dev>
In-Reply-To: <54629@nixpkgs.nixlore.dev>
References: <54629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54629/commits/0a27d6dddb70a3fee157a5bb96e761d0d6c8af82
X-GitHub-Login: ecoughlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openfortivpn/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/openfortivpn/default.nix b/pkgs/tools/networking/openfortivpn/default.nix
index 07ebaa072eac..b95c3aed8e62 100644
--- a/pkgs/tools/networking/openfortivpn/default.nix
+++ b/pkgs/tools/networking/openfortivpn/default.nix
@@ -20,9 +20,7 @@ in stdenv.mkDerivation {
 
   NIX_CFLAGS_COMPILE = "-Wno-error=unused-function";
 
-  preConfigure = ''
-    substituteInPlace src/tunnel.c --replace "/usr/sbin/pppd" "${ppp}/bin/pppd"
-  '';
+  configureFlags = [ "--with-pppd=${ppp}/bin/pppd" ];
 
   enableParallelBuilding = true;
 
