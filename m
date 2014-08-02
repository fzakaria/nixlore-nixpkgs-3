From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] include sqlite3 module instead of all of python
Date: Sat, 02 Aug 2014 01:38:56 +0000
Message-ID: <3429.patch.5bd1d12d6b17@nixpkgs.nixlore.dev>
In-Reply-To: <3429@nixpkgs.nixlore.dev>
References: <3429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3429/commits/5bd1d12d6b1791e602da7f4037df838a3086d905
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/fail2ban/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/fail2ban/default.nix b/pkgs/tools/security/fail2ban/default.nix
index fe4de3cbd620..cc2ce1db6b6a 100644
--- a/pkgs/tools/security/fail2ban/default.nix
+++ b/pkgs/tools/security/fail2ban/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pythonPackages, unzip, python27Full, systemd }:
+{ stdenv, fetchurl, python, pythonPackages, unzip, systemd }:
 
 let version = "0.9"; in
 
@@ -14,7 +14,7 @@ pythonPackages.buildPythonPackage {
 
   buildInputs = [ unzip ];
 
-  pythonPath = [ systemd python27Full ];
+  pythonPath = [ systemd python.modules.sqlite3 ];
 
   preConfigure = ''
     substituteInPlace setup.cfg \
