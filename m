From: "Jos van Bakel" <jos@codeaddict.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rbtools: propagate setuptools
Date: Tue, 15 Oct 2019 12:28:09 +0000
Message-ID: <71180.patch.f1c0d0555335@nixpkgs.nixlore.dev>
In-Reply-To: <71180@nixpkgs.nixlore.dev>
References: <71180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71180/commits/f1c0d0555335a637d5852e1ad5c3a8b14402c0af
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rbtools/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rbtools/default.nix b/pkgs/development/python-modules/rbtools/default.nix
index 2bd421729178..99f1df09bbf4 100644
--- a/pkgs/development/python-modules/rbtools/default.nix
+++ b/pkgs/development/python-modules/rbtools/default.nix
@@ -3,6 +3,7 @@
 , fetchurl
 , nose
 , six
+, setuptools
 , isPy3k
 }:
 
@@ -17,7 +18,7 @@ buildPythonPackage {
   };
 
   checkInputs = [ nose ];
-  propagatedBuildInputs = [ six ];
+  propagatedBuildInputs = [ six setuptools ];
 
   checkPhase = "LC_ALL=C nosetests";
 
