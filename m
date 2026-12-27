From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.usbtmc: update pname to fix build
Date: Sun, 27 Dec 2026 13:26:32 +0000
Message-ID: <608046.patch.c0fa2fe764e7@nixpkgs.nixlore.dev>
In-Reply-To: <608046@nixpkgs.nixlore.dev>
References: <608046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608046/commits/c0fa2fe764e77cd74541fdcd56315ebe2ef3ccdc
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the build fails with

  Executing pythonMetadataCheckPhase
  No package metadata was found for usbtmc

Change pname from 'usbtmc' to 'python-usbtmc' to fix the build.

Ref. https://github.com/NixOS/nixpkgs/issues/608011
---
 pkgs/development/python-modules/usbtmc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/usbtmc/default.nix b/pkgs/development/python-modules/usbtmc/default.nix
index 7e933a6c98c5..5670847404a2 100644
--- a/pkgs/development/python-modules/usbtmc/default.nix
+++ b/pkgs/development/python-modules/usbtmc/default.nix
@@ -6,7 +6,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "usbtmc";
+  pname = "python-usbtmc";
   version = "0.8";
   format = "setuptools";
 
