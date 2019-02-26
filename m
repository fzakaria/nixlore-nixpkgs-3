From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] pythonPackages.txaio: disable tests
Date: Tue, 26 Feb 2019 16:19:45 +0000
Message-ID: <56413.patch.d19eea7334f0@nixpkgs.nixlore.dev>
In-Reply-To: <56413@nixpkgs.nixlore.dev>
References: <56413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56413/commits/d19eea7334f0cdfabc5df95c05aa86f26fa79695
X-GitHub-Login: BenSchZA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See discussion in https://github.com/NixOS/nixpkgs/pull/53479

Fixes #53474
---
 pkgs/development/python-modules/txaio/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/txaio/default.nix b/pkgs/development/python-modules/txaio/default.nix
index 2bfdbae918a1..8c0b13a984dd 100644
--- a/pkgs/development/python-modules/txaio/default.nix
+++ b/pkgs/development/python-modules/txaio/default.nix
@@ -17,6 +17,8 @@ buildPythonPackage rec {
     py.test -k "not test_sdist"
   '';
 
+  doCheck = false;
+
   meta = with stdenv.lib; {
     description = "Utilities to support code that runs unmodified on Twisted and asyncio.";
     homepage    = "https://github.com/crossbario/txaio";
