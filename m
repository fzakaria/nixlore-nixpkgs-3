From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lit: be explicit about python used, as convention
Date: Thu, 29 Nov 2018 14:46:45 +0000
Message-ID: <51231.patch.b42eab83dc29@nixpkgs.nixlore.dev>
In-Reply-To: <51231@nixpkgs.nixlore.dev>
References: <51231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51231/commits/b42eab83dc295d2605478a9c03809133558c9a2c
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/lit/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/lit/default.nix b/pkgs/development/tools/misc/lit/default.nix
index ff3d989cd861..a31d8a66809f 100644
--- a/pkgs/development/tools/misc/lit/default.nix
+++ b/pkgs/development/tools/misc/lit/default.nix
@@ -1,10 +1,10 @@
-{ lib, python }:
+{ lib, python2 }:
 
-python.pkgs.buildPythonApplication rec {
+python2.pkgs.buildPythonApplication rec {
   pname = "lit";
   version = "0.7.0";
 
-  src = python.pkgs.fetchPypi {
+  src = python2.pkgs.fetchPypi {
     inherit pname version;
     sha256 = "13b32f1f1b3912bbf2bda91e9d1609abc92c0b4ce83276fe13a340516252e4b0";
   };
