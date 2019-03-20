From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] monitoring-plugins: add dig support
Date: Wed, 20 Mar 2019 16:12:25 +0000
Message-ID: <57973.patch.894b7e9f217f@nixpkgs.nixlore.dev>
In-Reply-To: <57973@nixpkgs.nixlore.dev>
References: <57973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57973/commits/894b7e9f217f0088370c7518b511e393fec3e1bc
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/plugins/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/plugins/default.nix b/pkgs/servers/monitoring/plugins/default.nix
index 54180c576045..f3796eaf134a 100644
--- a/pkgs/servers/monitoring/plugins/default.nix
+++ b/pkgs/servers/monitoring/plugins/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub, fetchpatch, autoreconfHook
 , coreutils, gnugrep, gnused, lm_sensors, net_snmp, openssh, openssl, perl
-, mysql, zlib, openldap
+, dnsutils, mysql, zlib, openldap
 , runtimeShell }:
 
 with stdenv.lib;
@@ -48,7 +48,7 @@ in stdenv.mkDerivation rec {
   '';
 
   # !!! make openssh a runtime dependency only
-  buildInputs = [ mysql net_snmp openldap openssh openssl perl zlib ];
+  buildInputs = [ dnsutils mysql net_snmp openldap openssh openssl perl zlib ];
 
   nativeBuildInputs = [ autoreconfHook ];
 
