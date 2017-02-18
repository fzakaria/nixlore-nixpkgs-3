From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python-gflags: 2.0 -> 3.1.1
Date: Sat, 18 Feb 2017 04:17:52 +0000
Message-ID: <22929.patch.c327cd3db2b8@nixpkgs.nixlore.dev>
In-Reply-To: <22929@nixpkgs.nixlore.dev>
References: <22929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22929/commits/c327cd3db2b8f56dcb47d5120e0c1f946ccbd5b1
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So many bugfixes.
---
 pkgs/top-level/python-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b93c25262bd8..d5b501bf7563 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12143,15 +12143,15 @@ in {
 
 
   gflags = buildPythonPackage rec {
-    name = "gflags-2.0";
+    name = "gflags-3.1.1";
 
     src = pkgs.fetchurl {
-      url = "http://python-gflags.googlecode.com/files/python-${name}.tar.gz";
-      sha256 = "1mkc7315bpmh39vbn0jq237jpw34zsrjr1sck98xi36bg8hnc41i";
+      url = "mirror://pypi/p/python-gflags/python-${name}.tar.gz";
+      sha256 = "0qvcizlz6r4511kl4jlg6fr34y1ka956dr2jj1q0qcklr94n9zxa";
     };
 
     meta = {
-      homepage = http://code.google.com/p/python-gflags/;
+      homepage = https://github.com/google/python-gflags;
       description = "A module for command line handling, similar to Google's gflags for C++";
     };
   };
