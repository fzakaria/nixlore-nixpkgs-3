From: =?utf-8?q?Robert_Sch=C3=BCtz?= <rschuetz17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Thu, 11 Apr 2019 03:00:43 +0000
Message-ID: <59295.patch.e98d60e15023@nixpkgs.nixlore.dev>
In-Reply-To: <59295@nixpkgs.nixlore.dev>
References: <59295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59295/commits/e98d60e1502334012f5cf47a0927dfabc9097fab
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: sveitser <sveitser@gmail.com>
---
 pkgs/development/python-modules/pytest-watch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-watch/default.nix b/pkgs/development/python-modules/pytest-watch/default.nix
index ca0ab433014f..02a895685c3b 100644
--- a/pkgs/development/python-modules/pytest-watch/default.nix
+++ b/pkgs/development/python-modules/pytest-watch/default.nix
@@ -1,4 +1,4 @@
-{ stdenv
+{ lib
 , buildPythonPackage
 , fetchPypi
 , colorama
@@ -19,7 +19,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ colorama docopt watchdog pytest ];
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "A zero-config CLI tool that runs pytest on file change";
     homepage    = https://github.com/joeyespo/pytest-watch;
     license     = licenses.mit;
