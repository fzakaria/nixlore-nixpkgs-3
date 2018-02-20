From: =?utf-8?q?Nicol=C3=B2_Balzarotti?= <anothersms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] papis: 0.5.2 -> 0.5.3
Date: Tue, 20 Feb 2018 22:55:44 +0000
Message-ID: <35252.patch.43860cc5147c@nixpkgs.nixlore.dev>
In-Reply-To: <35252@nixpkgs.nixlore.dev>
References: <35252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35252/commits/43860cc5147c460f5e6baa993c4f7fff05499c09
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/papis/default.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/misc/papis/default.nix b/pkgs/tools/misc/papis/default.nix
index de69712eb5ee..98713c571401 100644
--- a/pkgs/tools/misc/papis/default.nix
+++ b/pkgs/tools/misc/papis/default.nix
@@ -1,39 +1,43 @@
 { buildPythonApplication, lib, fetchFromGitHub
 , argcomplete, arxiv2bib, beautifulsoup4, bibtexparser
-, configparser, habanero, papis-python-rofi, pylibgen
-, prompt_toolkit, pyparser, python_magic, pyyaml
-, requests, unidecode, urwid, vobject, tkinter
+, configparser, dmenu-python, habanero, papis-python-rofi
+, pylibgen, prompt_toolkit, pyparser, pytest, python_magic
+, pyyaml, requests, unidecode, urwid, vobject, tkinter
 , vim
 }:
 
 buildPythonApplication rec {
   pname = "papis";
-  version = "0.5.2";
+  version = "0.5.3";
 
   # Missing tests on Pypi
   src = fetchFromGitHub {
     owner = "alejandrogallo";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0cw6ajdaknijka3j2bkkkn0bcxqifk825kq0a0rdbbmc6661pgxb";
+    sha256 = "1yc4ilb7bw099pi2vwawyf8mi0n1kp87wgwgwcwc841ibq62q8ic";
   };
 
   postPatch = "sed -i 's/configparser>=3.0.0/# configparser>=3.0.0/' setup.py";
 
   propagatedBuildInputs = [
     argcomplete arxiv2bib beautifulsoup4 bibtexparser
-    configparser habanero papis-python-rofi pylibgen
-    prompt_toolkit pyparser python_magic pyyaml
+    configparser dmenu-python habanero papis-python-rofi
+    pylibgen prompt_toolkit pyparser python_magic pyyaml
     requests unidecode urwid vobject tkinter
     vim
   ];
 
+  checkInputs = [ pytest ];
+
   # Papis tries to create the config folder under $HOME during the tests
-  preCheck = ''
+  checkPhase = ''
     mkdir -p check-phase
     export HOME=$(pwd)/check-phase
-  '';
 
+    make test
+    make test-non-pythonic
+  '';
 
   meta = {
     description = "Powerful command-line document and bibliography manager";
