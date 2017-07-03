From: "Johannes Frankenau" <johannes@frankenau.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] urlscan: 0.8.3 -> 0.8.6
Date: Mon, 03 Jul 2017 20:58:56 +0000
Message-ID: <27102.patch.425c1478e9a4@nixpkgs.nixlore.dev>
In-Reply-To: <27102@nixpkgs.nixlore.dev>
References: <27102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27102/commits/425c1478e9a4919d0bad5c2f65205e69c87747ec
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved from python-packages.nix to all-packages.nix because this is not
a Python library but just a Python application.
---
 pkgs/applications/misc/urlscan/default.nix | 14 +++++---------
 pkgs/top-level/all-packages.nix            |  5 +++++
 pkgs/top-level/python-packages.nix         |  2 --
 3 files changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/misc/urlscan/default.nix b/pkgs/applications/misc/urlscan/default.nix
index dc9cb3189d5b..bb6985736b1b 100644
--- a/pkgs/applications/misc/urlscan/default.nix
+++ b/pkgs/applications/misc/urlscan/default.nix
@@ -1,25 +1,21 @@
-{ stdenv, buildPythonPackage, fetchFromGitHub, urwid, pythonOlder }:
+{ stdenv, pythonPackages, fetchFromGitHub, urwid }:
 
-buildPythonPackage rec {
+pythonPackages.buildPythonApplication rec {
   name = "urlscan-${version}";
-  version = "0.8.3";
+  version = "0.8.6";
 
   src = fetchFromGitHub {
     owner = "firecat53";
     repo = "urlscan";
     rev = version;
-    # (equivalent but less nice(?): rev = "00333f6d03bf3151c9884ec778715fc605f58cc5")
-    sha256 = "0l40anfznam4d3q0q0jp2wwfrvfypz9ppbpjyzjdrhb3r2nizb0y";
+    sha256 = "1v26fni64n0lbv37m35plh2bsrvhpb4ibgmg2mv05qfc3df721s5";
   };
 
   propagatedBuildInputs = [ urwid ];
 
-  # FIXME doesn't work with 2.7; others than 2.7 and 3.5 were not tested (yet)
-  disabled = !pythonOlder "3.5";
-
   meta = with stdenv.lib; {
     description = "Mutt and terminal url selector (similar to urlview)";
     license = licenses.gpl2;
-    maintainers = [ maintainers.dpaetzel ];
+    maintainers = with maintainers; [ dpaetzel jfrankenau ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 593fb7d3a368..29ce1665758a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4523,6 +4523,11 @@ with pkgs;
 
   uriparser = callPackage ../development/libraries/uriparser {};
 
+  urlscan = callPackage ../applications/misc/urlscan {
+    pythonPackages = python3Packages;
+    urwid = python3Packages.urwid;
+  };
+
   urlview = callPackage ../applications/misc/urlview {};
 
   usbmuxd = callPackage ../tools/misc/usbmuxd {};
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0a8c9d7fcf7f..c52fc6ab9a26 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -30308,8 +30308,6 @@ EOF
 
   uranium = callPackage ../development/python-modules/uranium { };
 
-  urlscan = callPackage ../applications/misc/urlscan { };
-
   vine = buildPythonPackage rec {
     name = "vine-${version}";
     version = "1.1.3";
