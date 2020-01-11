From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.caldav: xandikos, unbreak
Date: Sat, 11 Jan 2020 06:10:22 +0000
Message-ID: <77493.patch.5090293d3191@nixpkgs.nixlore.dev>
In-Reply-To: <77493@nixpkgs.nixlore.dev>
References: <77493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77493/commits/5090293d3191e7a1deef8c0b048736d9969616cf
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/caldav/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/caldav/default.nix b/pkgs/development/python-modules/caldav/default.nix
index 895775eb87f5..fcefff003998 100644
--- a/pkgs/development/python-modules/caldav/default.nix
+++ b/pkgs/development/python-modules/caldav/default.nix
@@ -1,11 +1,12 @@
 { lib, buildPythonPackage, fetchPypi
-, tzlocal, requests, vobject, lxml, nose }:
+, tzlocal, requests, vobject, lxml, nose, xandikos }:
 
 buildPythonPackage rec {
   pname = "caldav";
   version = "0.6.2";
 
   propagatedBuildInputs = [ tzlocal requests vobject lxml nose ];
+  checkInputs = [ xandikos ];
 
   src = fetchPypi {
     inherit pname version;
@@ -17,6 +18,5 @@ buildPythonPackage rec {
     homepage = "https://pythonhosted.org/caldav/";
     license = licenses.asl20;
     maintainers = with maintainers; [ marenz ];
-    broken = true; # missing xandikos package
   };
 }
