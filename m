From: "Martin Geisler" <martin@geisler.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/4]_pex:_fix_=E2=80=9CWarning,_using_a_UrllibContext_wh?= =?utf-8?q?ich_is_known_to_be_flaky=E2=80=9D?=
Date: Thu, 23 Aug 2018 09:48:20 +0000
Message-ID: <45497.patch.fe28a84920ba@nixpkgs.nixlore.dev>
In-Reply-To: <45497@nixpkgs.nixlore.dev>
References: <45497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45497/commits/fe28a84920bae5eeff7576991d049b7eeb82b165
X-GitHub-Login: mgeisler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without requests, pex will emit a number of warnings to the terminal
when building pex files:

  % ./result/bin/pex -v httpie -o http
  pex: Warning, using a UrllibContext which is known to be flaky.
  pex: Please build pex with the requests module for more reliable downloads.
  pex: Warning, using a UrllibContext which is known to be flaky.
  pex: Please build pex with the requests module for more reliable downloads.

This fixes these warnings.
---
 pkgs/development/python-modules/pex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
index a818ae8d45ec..81dbe2e2d235 100644
--- a/pkgs/development/python-modules/pex/default.nix
+++ b/pkgs/development/python-modules/pex/default.nix
@@ -1,4 +1,4 @@
-{lib, buildPythonPackage, fetchPypi, setuptools, wheel, pytest}:
+{lib, buildPythonPackage, fetchPypi, setuptools, wheel, requests, pytest}:
 
 buildPythonPackage rec {
   name = "pex-${version}";
@@ -10,7 +10,7 @@ buildPythonPackage rec {
     inherit version;
   };
 
-  propagatedBuildInputs = [ setuptools wheel ];
+  propagatedBuildInputs = [ setuptools wheel requests ];
   checkInputs = [ pytest ];
 
   prePatch = ''
