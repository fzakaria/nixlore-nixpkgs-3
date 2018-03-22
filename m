From: "Vaibhav Sagar" <vaibhavsagar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python2Packages.notebook: fix tests
Date: Thu, 22 Mar 2018 12:49:45 +0000
Message-ID: <37620.patch.cafd433e8c11@nixpkgs.nixlore.dev>
In-Reply-To: <37620@nixpkgs.nixlore.dev>
References: <37620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37620/commits/cafd433e8c1108f2dd6f196a07218e5782661e4f
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were accidentally broken by #37615.
---
 pkgs/development/python-modules/notebook/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/notebook/default.nix b/pkgs/development/python-modules/notebook/default.nix
index 12e2d15dcc66..37c5774bba25 100644
--- a/pkgs/development/python-modules/notebook/default.nix
+++ b/pkgs/development/python-modules/notebook/default.nix
@@ -43,7 +43,7 @@ buildPythonPackage rec {
 
   # disable warning_filters
   preCheck = lib.optionalString (!isPy3k) ''
-    touch setup.cfg
+    echo "" > setup.cfg
   '';
 
   checkPhase = ''
