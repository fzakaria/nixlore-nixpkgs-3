From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] monitoring-plugins: add ldap support
Date: Wed, 20 Mar 2019 16:12:24 +0000
Message-ID: <57973.patch.96003801d25f@nixpkgs.nixlore.dev>
In-Reply-To: <57973@nixpkgs.nixlore.dev>
References: <57973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57973/commits/96003801d25f31500be2a0ed620ff57594d9a905
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/plugins/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/plugins/default.nix b/pkgs/servers/monitoring/plugins/default.nix
index 26bcaf519dd3..54180c576045 100644
--- a/pkgs/servers/monitoring/plugins/default.nix
+++ b/pkgs/servers/monitoring/plugins/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub, fetchpatch, autoreconfHook
 , coreutils, gnugrep, gnused, lm_sensors, net_snmp, openssh, openssl, perl
-, mysql, zlib
+, mysql, zlib, openldap
 , runtimeShell }:
 
 with stdenv.lib;
@@ -48,7 +48,7 @@ in stdenv.mkDerivation rec {
   '';
 
   # !!! make openssh a runtime dependency only
-  buildInputs = [ mysql net_snmp openssh openssl perl zlib ];
+  buildInputs = [ mysql net_snmp openldap openssh openssl perl zlib ];
 
   nativeBuildInputs = [ autoreconfHook ];
 
