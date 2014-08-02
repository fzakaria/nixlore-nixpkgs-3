From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] re-include gamin
Date: Sat, 02 Aug 2014 01:38:57 +0000
Message-ID: <3429.patch.4a335b215a9c@nixpkgs.nixlore.dev>
In-Reply-To: <3429@nixpkgs.nixlore.dev>
References: <3429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3429/commits/4a335b215a9c2a29f5cc9537ac25804098a4e7af
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/fail2ban/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/fail2ban/default.nix b/pkgs/tools/security/fail2ban/default.nix
index cc2ce1db6b6a..6b5c69c3d2e2 100644
--- a/pkgs/tools/security/fail2ban/default.nix
+++ b/pkgs/tools/security/fail2ban/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, python, pythonPackages, unzip, systemd }:
+{ stdenv, fetchurl, python, pythonPackages, unzip, systemd, gamin }:
 
 let version = "0.9"; in
 
@@ -14,7 +14,7 @@ pythonPackages.buildPythonPackage {
 
   buildInputs = [ unzip ];
 
-  pythonPath = [ systemd python.modules.sqlite3 ];
+  pythonPath = [ systemd python.modules.sqlite3 gamin ];
 
   preConfigure = ''
     substituteInPlace setup.cfg \
