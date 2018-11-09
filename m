From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nginx, simp_le: add link to nixos test for acme module
Date: Fri, 09 Nov 2018 14:24:31 +0000
Message-ID: <50026.patch.0dc5c94e5cff@nixpkgs.nixlore.dev>
In-Reply-To: <50026@nixpkgs.nixlore.dev>
References: <50026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50026/commits/0dc5c94e5cff15e0bcbf1be06893f16f470ed1d8
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/acme.nix                 | 2 ++
 pkgs/servers/http/nginx/generic.nix  | 4 ++++
 pkgs/tools/admin/simp_le/default.nix | 5 ++++-
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
index 4669a092433e..efd37206690b 100644
--- a/nixos/tests/acme.nix
+++ b/nixos/tests/acme.nix
@@ -36,4 +36,6 @@ in import ./make-test.nix {
     $client->waitForUnit("default.target");
     $client->succeed('curl https://example.com/ | grep -qF "hello world"');
   '';
+
+  meta.timeout = 120;
 }
diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 25ff20635aff..c71c28d0e109 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -1,5 +1,6 @@
 { stdenv, fetchurl, openssl, zlib, pcre, libxml2, libxslt
 , gd, geoip
+, nixosTests
 , withDebug ? false
 , withStream ? true
 , withMail ? false
@@ -76,5 +77,8 @@ stdenv.mkDerivation {
     license     = licenses.bsd2;
     platforms   = platforms.all;
     maintainers = with maintainers; [ thoughtpolice raskin fpletz ];
+    tests = {
+      acme = nixosTests.acme;
+    };
   };
 }
diff --git a/pkgs/tools/admin/simp_le/default.nix b/pkgs/tools/admin/simp_le/default.nix
index f5be7719d0d2..2c9f682adbd3 100644
--- a/pkgs/tools/admin/simp_le/default.nix
+++ b/pkgs/tools/admin/simp_le/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, python3Packages, bash }:
+{ stdenv, python3Packages, bash, nixosTests }:
 
 python3Packages.buildPythonApplication rec {
   pname = "simp_le-client";
@@ -30,5 +30,8 @@ python3Packages.buildPythonApplication rec {
     license = licenses.gpl3;
     maintainers = with maintainers; [ gebner makefu ];
     platforms = platforms.linux;
+    tests = {
+      acme = nixosTests.acme;
+    };
   };
 }
