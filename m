From: "Raphael Das Gupta" <raphael.das.gupta@hsr.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lektor: 2.3 -> 3.1.3
Date: Fri, 15 Feb 2019 10:38:34 +0000
Message-ID: <55818.patch.f64be2ef8748@nixpkgs.nixlore.dev>
In-Reply-To: <55818@nixpkgs.nixlore.dev>
References: <55818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55818/commits/f64be2ef8748f086f82611069cacf6a45c589f42
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lektor/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/lektor/default.nix b/pkgs/development/python-modules/lektor/default.nix
index f47a98eaf2a2..0d679b01af8a 100644
--- a/pkgs/development/python-modules/lektor/default.nix
+++ b/pkgs/development/python-modules/lektor/default.nix
@@ -1,4 +1,6 @@
 { stdenv
+, lib
+, isPy3k
 , buildPythonPackage
 , fetchFromGitHub
 , click
@@ -7,7 +9,9 @@
 , requests
 , mistune
 , inifile
+, enum34
 , Babel
+, functools32
 , jinja2
 , flask
 , pyopenssl
@@ -17,20 +21,20 @@
 
 buildPythonPackage rec {
   pname = "lektor";
-  version = "2.3";
+  version = "3.1.3";
 
   src = fetchFromGitHub {
     owner = "lektor";
     repo = "lektor";
-    rev = "${version}";
-    sha256 = "1n0ylh1sbpvi9li3g6a7j7m28njfibn10y6s2gayjxwm6fpphqxy";
+    rev = version;
+    sha256 = "16qw68rz5q77w84lwyhjpfd3bm4mfrhcjrnxwwnz3vmi610h68hx";
   };
 
   buildInputs = [ pkgs.glibcLocales ];
   propagatedBuildInputs = [
     click watchdog exifread requests mistune inifile Babel jinja2
     flask pyopenssl ndg-httpsclient
-  ];
+  ] ++ lib.optional (!isPy3k) [enum34 functools32];
 
   LC_ALL="en_US.UTF-8";
 
