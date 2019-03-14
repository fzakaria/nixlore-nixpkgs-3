From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.weboob: add pyqt5 as native input
Date: Thu, 14 Mar 2019 17:41:04 +0000
Message-ID: <57653.patch.72679615a102@nixpkgs.nixlore.dev>
In-Reply-To: <57653@nixpkgs.nixlore.dev>
References: <57653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57653/commits/72679615a102ed8a74aa4971c0288f136bb4726b
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't notice it wasn't there. This should make it so we
don't have to set the environment variable anymore.
---
 pkgs/development/python-modules/weboob/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/weboob/default.nix b/pkgs/development/python-modules/weboob/default.nix
index a3d06a248c30..fd617299aa0d 100644
--- a/pkgs/development/python-modules/weboob/default.nix
+++ b/pkgs/development/python-modules/weboob/default.nix
@@ -40,17 +40,12 @@ in buildPythonPackage rec {
     }; p' weboob/browser/browsers.py weboob/browser/pages.py
   '';
 
-  # Would fail with `Could not find executable: pyuic5`.
-  # That executable will be looked up from an environment variable
-  # in this format when available
-  #
-  # See: https://git.weboob.org/weboob/weboob/blob/1.3/setup.py#L32
-  PYUIC5_EXECUTABLE = "${pyqt5}/bin/pyuic5";
-
   setupPyBuildFlags = ["--qt" "--xdg"];
 
   checkInputs = [ nose ];
 
+  nativeBuildInputs = [ pyqt5 ];
+
   propagatedBuildInputs = [ pillow prettytable pyyaml dateutil
     gdata requests mechanize feedparser lxml gnupg pyqt5 libyaml
     simplejson cssselect futures pdfminer termcolor
