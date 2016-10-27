From: "Igor Sharonov" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pyjwt: 1.4.0 -> 1.4.2
Date: Thu, 27 Oct 2016 19:34:18 +0000
Message-ID: <19935.patch.ac42b41fd357@nixpkgs.nixlore.dev>
In-Reply-To: <19935@nixpkgs.nixlore.dev>
References: <19935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19935/commits/ac42b41fd3577cd95a0224b6051def53a31e1a83
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6fcd44dac0b6..ac9fda68d8e9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15800,7 +15800,7 @@ in modules // {
 
     buildInputs = with self; [ mock nose unittest2 ];
 
-    propagatedBuildInputs = with self; [ pycrypto blinker pyjwt ];
+    propagatedBuildInputs = with self; [ pycrypto blinker pyjwt_1_4 ];
 
     meta = {
       homepage = https://github.com/idan/oauthlib;
@@ -19958,12 +19958,12 @@ in modules // {
   };
 
   pyjwt = buildPythonPackage rec {
-    version = "1.4.0";
+    version = "1.4.2";
     name = "pyjwt-${version}";
 
     src = pkgs.fetchurl {
       url = "http://github.com/progrium/pyjwt/archive/${version}.tar.gz";
-      sha256 = "118rzhpyvx1h4hslms4fdizyv6mnyd4g34fv089lvs116pj08k9c";
+      sha256 = "06vg84aicwkv0kli8i4jhg0kc6298cmh38ib058q01yxzk6q17gn";
     };
 
     propagatedBuildInputs = with self; [ pycrypto ecdsa ];
@@ -19979,6 +19979,21 @@ in modules // {
     };
   };
 
+  # oauthlib 0.7.2 works with PyJWT==1.4.0
+  pyjwt_1_4 = buildPythonPackage rec {
+    version = "1.4.0";
+    name = "pyjwt-${version}";
+
+    src = pkgs.fetchurl {
+      url = "http://github.com/progrium/pyjwt/archive/${version}.tar.gz";
+      sha256 = "118rzhpyvx1h4hslms4fdizyv6mnyd4g34fv089lvs116pj08k9c";
+    };
+
+    propagatedBuildInputs = with self; [ pycrypto ecdsa ];
+
+    inherit (self.pyjwt) meta;
+  };
+
   pykickstart = buildPythonPackage rec {
     name = "pykickstart-${version}";
     version = "1.99.39";
