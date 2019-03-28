From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python.pkgs.mysqlclient: fix build
Date: Thu, 28 Mar 2019 17:59:43 +0000
Message-ID: <58498.patch.0dd99c0fa0cf@nixpkgs.nixlore.dev>
In-Reply-To: <58498@nixpkgs.nixlore.dev>
References: <58498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58498/commits/0dd99c0fa0cf8416dec9c10b7abb9b1c943a6a63
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fallout of https://github.com/NixOS/nixpkgs/pull/54182
fixes https://github.com/NixOS/nixpkgs/issues/57263

(cherry picked from commit ea7885fd7a5e544b0aa8ec65c1d15eee3be73022)
---
 pkgs/development/python-modules/mysqlclient/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/mysqlclient/default.nix b/pkgs/development/python-modules/mysqlclient/default.nix
index 58d545da6243..c43c45df600c 100644
--- a/pkgs/development/python-modules/mysqlclient/default.nix
+++ b/pkgs/development/python-modules/mysqlclient/default.nix
@@ -4,6 +4,10 @@ buildPythonPackage rec {
   pname = "mysqlclient";
   version = "1.4.2.post1";
 
+  nativeBuildInputs = [
+    mysql.connector-c
+  ];
+
   buildInputs = [
     mysql.connector-c
   ];
