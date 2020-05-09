From: "Jon" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python2Packages.pyenchant: disable python2
Date: Sat, 09 May 2020 16:34:09 +0000
Message-ID: <87404.patch.600514585dfa@nixpkgs.nixlore.dev>
In-Reply-To: <87404@nixpkgs.nixlore.dev>
References: <87404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87404/commits/600514585dfa0a00876d1b9d93ffdb73a024246e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Abandoned upstream
---
 pkgs/development/python-modules/pyenchant/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyenchant/default.nix b/pkgs/development/python-modules/pyenchant/default.nix
index b775a1a01579..91626bd5e555 100644
--- a/pkgs/development/python-modules/pyenchant/default.nix
+++ b/pkgs/development/python-modules/pyenchant/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , buildPythonPackage
+, isPy27
 , fetchPypi
 , enchant2
 }:
@@ -7,6 +8,7 @@
 buildPythonPackage rec {
   pname = "pyenchant";
   version = "3.0.1";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
