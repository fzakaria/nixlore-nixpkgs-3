From: =?utf-8?q?Kristoffer_S=C3=B8holm?= <k.soeholm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pwntools: disable tests
Date: Sun, 17 Dec 2017 18:47:52 +0000
Message-ID: <32770.patch.56949d7e7526@nixpkgs.nixlore.dev>
In-Reply-To: <32770@nixpkgs.nixlore.dev>
References: <32770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32770/commits/56949d7e7526a9f2d874045e2abefa0a463961ec
X-GitHub-Login: kristoff3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There aren't any tests to run, and now the package fails to build
because of a crash while looking if there are any tests.
---
 pkgs/development/python-modules/pwntools/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
index 11f80ca3b2e8..a186c3995488 100644
--- a/pkgs/development/python-modules/pwntools/default.nix
+++ b/pkgs/development/python-modules/pwntools/default.nix
@@ -17,6 +17,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ Mako packaging pysocks pygments ROPGadget capstone paramiko pip psutil pyelftools pypandoc pyserial dateutil requests tox pandoc unicorn intervaltree ];
 
   disabled = isPy3k;
+  doCheck = false; # no setuptools tests for the package
 
   meta = with stdenv.lib; {
     homepage = "http://pwntools.com";
