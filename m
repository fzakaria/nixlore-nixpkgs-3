From: "Evan Danaher" <edanaher@edanaher.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python-packages: Add libraries required for pebble-sdk
Date: Fri, 03 Mar 2017 14:19:16 +0000
Message-ID: <23445.patch.1aa04e844626@nixpkgs.nixlore.dev>
In-Reply-To: <23445@nixpkgs.nixlore.dev>
References: <23445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23445/commits/1aa04e8446264a486b07a14baf2c2406c841b91d
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- peewee
- pypng
- progressbar2
- pyqrcode
- wsgiref
---
 pkgs/top-level/python-packages.nix | 78 ++++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d5a2ee462ba8..1381e2c1c576 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6484,6 +6484,23 @@ in {
     };
   };
 
+  peewee = buildPythonPackage rec {
+    name = "peewee-2.8.8";
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/p/peewee/${name}.tar.gz";
+      sha256 = "1l99j1pa6ijxd42xdwgl72w8apa34c03ixw2dcmfdkcfrz4s2wj5";
+    };
+
+    # Tries and fails to pull in pytest-mock
+    doCheck = false;
+
+    meta = with pkgs.stdenv.lib; {
+      homepage = https://github.com/coleifer/peewee;
+      license = licenses.mit;
+      description = "a small, expressive orm";
+    };
+  };
+
   peppercorn = buildPythonPackage rec {
     name = "peppercorn-0.5";
 
@@ -6681,8 +6698,23 @@ in {
     inherit pythonOlder;
   };
 
+
   pyphen = callPackage ../development/python-modules/pyphen {};
 
+  pypng = buildPythonPackage rec {
+    name = "pypng-0.0.18";
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/p/pypng/${name}.tar.gz";
+      sha256 = "0cnrxh7m5vcv502fq7rfms0z5w50lyayrarxrgi8fccy64316nlq";
+    };
+
+    meta = with pkgs.stdenv.lib; {
+      homepage = "https://github.com/drj11/pypng";
+      license = licenses.mit;
+      description = "Pure Python PNG image encoder/decoder";
+    };
+  };
+
   pypoppler = buildPythonPackage rec {
     name = "pypoppler-${version}";
     version = "0.12.2";
@@ -16242,6 +16274,22 @@ in {
     };
   });
 
+  progressbar2 = buildPythonPackage (rec {
+    name = "progressbar2-2.7.3";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/p/progressbar2/${name}.tar.gz";
+      sha256 = "155pf01ca6jrl9jyjr80fprnzjy33mxrnsdj1pjwiqzbab3zyrl3";
+    };
+
+    meta = {
+      homepage = https://pypi.python.org/pypi/progressbar2;
+      description = "Provides visual (yet text based) progress to long running operations";
+      license = licenses.bsd;
+      maintainers = with maintainers; [ edanaher ];
+    };
+  });
+
   ldap = callPackage ../development/python-modules/ldap {
     inherit (pkgs) openldap cyrus_sasl openssl;
   };
@@ -18314,6 +18362,22 @@ in {
       };
     in if isPy3k then py3 else py2;
 
+  pyqrcode = buildPythonPackage rec {
+    name = "PyQRCode-1.2.1";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/P/PyQRCode/${name}.tar.gz";
+      sha256 = "1m9ln8k9v7dfbh1i81225hx5mdsh8mpf9g7r4wpbfmiyfcs7dgzx";
+    };
+
+    meta = {
+      description = "A QR code generator written purely in Python with SVG, EPS, PNG and terminal output";
+      home = "https://pypi.python.org/pypi/PyQRCode/";
+      license = licenses.bsd;
+    };
+  };
+
+
   pythondaemon = buildPythonPackage rec {
     name = "python-daemon-${version}";
     version = "2.1.1";
@@ -20519,6 +20583,20 @@ EOF
 
   magic-wormhole = callPackage ../development/python-modules/magic-wormhole { };
 
+  wsgiref = buildPythonPackage rec {
+    name = "wsgiref-0.1.2";
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/w/wsgiref/${name}.zip";
+      sha256 = "0y8fyjmpq7vwwm4x732w97qbkw78rjwal5409k04cw4m03411rn7";
+    };
+
+    meta = with pkgs.stdenv.lib; {
+      homepage = https://pypi.python.org/pypi/wsgiref;
+      license = "PSF or ZPL";
+      description = "WSGI (PEP 333) Reference Library";
+    };
+  };
+
   wsgiproxy2 = buildPythonPackage rec {
     name = "WSGIProxy2-0.4.2";
 
