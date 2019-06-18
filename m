From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.docker: 4.0.1 -> 4.0.2
Date: Tue, 18 Jun 2019 22:56:43 +0000
Message-ID: <63480.patch.73352188ba78@nixpkgs.nixlore.dev>
In-Reply-To: <63480@nixpkgs.nixlore.dev>
References: <63480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63480/commits/73352188ba788e8cdba81c977e08360f257ccd6a
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docker/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/docker/default.nix b/pkgs/development/python-modules/docker/default.nix
index 74274bea9887..d82cc0d3f6b8 100644
--- a/pkgs/development/python-modules/docker/default.nix
+++ b/pkgs/development/python-modules/docker/default.nix
@@ -1,15 +1,20 @@
 { stdenv, buildPythonPackage, fetchPypi, isPy27
-, six, requests, websocket_client, mock, pytest
-, paramiko, backports_ssl_match_hostname
+, backports_ssl_match_hostname
+, mock
+, paramiko
+, pytest
+, requests
+, six
+, websocket_client
 }:
 
 buildPythonPackage rec {
-  version = "4.0.1";
+  version = "4.0.2";
   pname = "docker";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1284sqy3r6nxyz43vrpzqf25hsidpr0v4cgnbvavg2dl47bkf77n";
+    sha256 = "0r1i46h8x1vfvadayyvmh5hc6mpzgv3vvp6pv4g1wavamya2wnyc";
   };
 
   propagatedBuildInputs = [
