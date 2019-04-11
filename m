From: "Andrey Golovizin" <ag@sologoc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitAndTools.git-remote-hg: refactor
Date: Thu, 11 Apr 2019 20:32:08 +0000
Message-ID: <59332.patch.b353f4df1de2@nixpkgs.nixlore.dev>
In-Reply-To: <59332@nixpkgs.nixlore.dev>
References: <59332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59332/commits/b353f4df1de2eb943b42c2e3a7bfc3a0d7331e7c
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use buildPythonApplication, organize build inputs.
---
 .../git-and-tools/git-remote-hg/default.nix   | 17 ++++++++-------
 .../patches/no-dynamic-git-version.patch      | 21 +++++++++++++++++++
 2 files changed, 30 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/version-management/git-and-tools/git-remote-hg/patches/no-dynamic-git-version.patch

diff --git a/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix b/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix
index bc91207a3dc5..6fa67113ad26 100644
--- a/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix
@@ -1,11 +1,12 @@
-{ stdenv, fetchFromGitHub, mercurial, makeWrapper,
+{ stdenv, fetchFromGitHub, mercurial, python2Packages,
   asciidoc, xmlto, docbook_xsl, docbook_xml_dtd_45, libxslt, libxml2
 }:
 
-stdenv.mkDerivation rec {
+python2Packages.buildPythonApplication rec {
   version = "1.0.0";
   pname = "git-remote-hg";
 
+  # not using fetchPypi - the PyPI tarball does not include the manpage
   src = fetchFromGitHub {
     owner = "mnauw";
     repo = "git-remote-hg";
@@ -13,17 +14,17 @@ stdenv.mkDerivation rec {
     sha256 = "0anl054zdi5rg5m4bm1n763kbdjkpdws3c89c8w8m5gq1ifsbd4d";
   };
 
-  buildInputs = [ mercurial.python mercurial makeWrapper
-    asciidoc xmlto docbook_xsl docbook_xml_dtd_45 libxslt libxml2
-  ];
+  nativeBuildInputs = [ asciidoc xmlto docbook_xsl docbook_xml_dtd_45 libxslt libxml2 ];
+  propagatedBuildInputs = [ mercurial ];
 
   doCheck = false;
 
-  installFlags = "HOME=\${out} install-doc";
+  patches = [
+    ./patches/no-dynamic-git-version.patch
+  ];
 
   postInstall = ''
-    wrapProgram $out/bin/git-remote-hg \
-      --prefix PYTHONPATH : "$(echo ${mercurial}/lib/python*/site-packages):$(echo ${mercurial.python}/lib/python*/site-packages)${stdenv.lib.concatMapStrings (x: ":$(echo ${x}/lib/python*/site-packages)") mercurial.pythonPackages or []}"
+    make "HOME=${placeholder "out"}" install-doc;
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/applications/version-management/git-and-tools/git-remote-hg/patches/no-dynamic-git-version.patch b/pkgs/applications/version-management/git-and-tools/git-remote-hg/patches/no-dynamic-git-version.patch
new file mode 100644
index 000000000000..82dd65959dd6
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/git-remote-hg/patches/no-dynamic-git-version.patch
@@ -0,0 +1,21 @@
+diff --git a/setup.py b/setup.py
+index 26afd17..2410636 100644
+--- a/setup.py
++++ b/setup.py
+@@ -5,15 +5,7 @@ import subprocess
+ import sys
+ import os
+ 
+-# derive version from git repo
+-cmd = ["git", "describe", "--tags"]
+-commit = os.environ.get('REV', None)
+-if commit:
+-  cmd.append(commit)
+-process = subprocess.Popen(cmd, stdout=subprocess.PIPE)
+-version = process.communicate()[0].strip()
+-# strip leading v
+-version = version[1:]
++version = "1.0.0"
+ 
+ # check for released version
+ assert (len(version) > 0)
