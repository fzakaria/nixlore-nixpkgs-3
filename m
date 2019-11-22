From: "Dima" <dgoldin+github@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python27Packages.cherrypy: fix build
Date: Fri, 22 Nov 2019 14:42:32 +0000
Message-ID: <73922.patch.34a05bd5454e@nixpkgs.nixlore.dev>
In-Reply-To: <73922@nixpkgs.nixlore.dev>
References: <73922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73922/commits/34a05bd5454eeccf323597232c4ed5c76f40193f
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the recent update of python 2.7 from 2.7.16 to 2.7.17
(see 05dfc5063928030483ad5f5e468d3b9ec8632a1d) the
`StaticTest::test_null_bytes` test case started failing on 2.7
too.

This is because additional validation has been backported to
httplib in PR 13315 in https://github.com/python/cpython to
to address a security issue.

(cherry picked from commit 1295a8e9feb3f7f99f53c93234a680c18eca8dda)
---
 pkgs/development/python-modules/cherrypy/17.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cherrypy/17.nix b/pkgs/development/python-modules/cherrypy/17.nix
index d9b9166e0f0d..2b1d22994c09 100644
--- a/pkgs/development/python-modules/cherrypy/17.nix
+++ b/pkgs/development/python-modules/cherrypy/17.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   ];
 
   checkPhase = ''
-    pytest ${stdenv.lib.optionalString stdenv.isDarwin "--ignore=cherrypy/test/test_wsgi_unix_socket.py"}
+    pytest --deselect=cherrypy/test/test_static.py::StaticTest::test_null_bytes ${stdenv.lib.optionalString stdenv.isDarwin "--ignore=cherrypy/test/test_wsgi_unix_socket.py"}
   '';
 
   meta = with stdenv.lib; {
