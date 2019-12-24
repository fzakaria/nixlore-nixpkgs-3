From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] offlineimap: add proxy dependency
Date: Tue, 24 Dec 2019 02:50:14 +0000
Message-ID: <76347.patch.c56199acab73@nixpkgs.nixlore.dev>
In-Reply-To: <76347@nixpkgs.nixlore.dev>
References: <76347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76347/commits/c56199acab73953647c1fb4dc9861ed63ff79af1
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/offlineimap/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/offlineimap/default.nix b/pkgs/tools/networking/offlineimap/default.nix
index a14f8187b7d9..07dcea5a4c61 100644
--- a/pkgs/tools/networking/offlineimap/default.nix
+++ b/pkgs/tools/networking/offlineimap/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, python2Packages,
-  asciidoc, cacert, libxml2, libxslt, docbook_xsl }:
+  asciidoc, cacert, libxml2, libxslt, docbook_xsl, enableProxy ? false }:
 
 python2Packages.buildPythonApplication rec {
   version = "7.3.0";
@@ -23,7 +23,10 @@ python2Packages.buildPythonApplication rec {
   doCheck = false;
 
   nativeBuildInputs = [ asciidoc libxml2 libxslt docbook_xsl ];
-  propagatedBuildInputs = with python2Packages; [ six kerberos rfc6555 ];
+  propagatedBuildInputs = with python2Packages; [ six kerberos rfc6555 ]
+                                             ++ (if enableProxy
+                                                   then [ pysocks ]
+                                                   else [  ]);
 
   postInstall = ''
     make -C docs man
