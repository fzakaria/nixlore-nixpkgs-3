From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cleanups
Date: Mon, 23 Sep 2019 14:25:34 +0000
Message-ID: <69301.patch.3c74a333f961@nixpkgs.nixlore.dev>
In-Reply-To: <69301@nixpkgs.nixlore.dev>
References: <69301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69301/commits/3c74a333f961c35b569cf87f7b71962acfa09086
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/plugins/openvpn.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/plugins/openvpn.nix b/pkgs/servers/monitoring/plugins/openvpn.nix
index 629e500ce9e4..2b7e69ab8f0b 100644
--- a/pkgs/servers/monitoring/plugins/openvpn.nix
+++ b/pkgs/servers/monitoring/plugins/openvpn.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, python3Packages }:
+{ lib, fetchFromGitHub, python3Packages }:
 
 python3Packages.buildPythonApplication rec {
   pname = "check-openvpn";
@@ -14,8 +14,8 @@ python3Packages.buildPythonApplication rec {
   # no tests
   doCheck = false;
 
-  meta = with stdenv.lib; {
-    description = "A sensu plugin for OpenVPN";
+  meta = with lib; {
+    description = "A nagios/icinga/sensu check plugin for OpenVPN";
     license = licenses.mit;
     maintainers = with maintainers; [ peterhoeg ];
   };
