From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] pythonPackages.pycurl: Fix darwin build
Date: Sun, 08 Apr 2018 01:04:50 +0000
Message-ID: <38586.patch.c4613741ebb0@nixpkgs.nixlore.dev>
In-Reply-To: <38586@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586/commits/c4613741ebb0477a55816a7e925f9eb92f8a9d1a
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 42555f6c7dc88c014f0963d6c030f740526d5fbb)
---
 pkgs/top-level/python-packages.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2502381a0ddb..f8785fd651bb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12545,7 +12545,23 @@ in {
       sha256 = "0v5w66ir3siimfzg3kc8hfrrilwwnbxq5bvipmrpyxar0kw715vf";
     };
 
-  pycurl = callPackage ../development/python-modules/pycurl { };
+    buildInputs = with self; [ pkgs.curl pkgs.openssl.out ];
+
+    checkInputs = with self; [ bottle pytest nose ];
+    checkPhase = ''
+      py.test -k "not test_ssl_in_static_libs" tests
+    '';
+
+    preConfigure = ''
+      substituteInPlace setup.py --replace '--static-libs' '--libs'
+      export PYCURL_SSL_LIBRARY=openssl
+    '';
+
+    meta = {
+      homepage = http://pycurl.sourceforge.net/;
+      description = "Python wrapper for libcurl";
+    };
+  });
 
   pycurl2 = buildPythonPackage (rec {
     name = "pycurl2-7.20.0";
