From: "Robert Djubek" <envy1988@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.weboob: fix build
Date: Wed, 13 Mar 2019 01:00:14 +0000
Message-ID: <57555.patch.ada3fa39657d@nixpkgs.nixlore.dev>
In-Reply-To: <57555@nixpkgs.nixlore.dev>
References: <57555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57555/commits/ada3fa39657d9186053d52d9e40b778b947cd576
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/weboob/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/weboob/default.nix b/pkgs/development/python-modules/weboob/default.nix
index 93a17ea4425d..a3d06a248c30 100644
--- a/pkgs/development/python-modules/weboob/default.nix
+++ b/pkgs/development/python-modules/weboob/default.nix
@@ -40,6 +40,13 @@ in buildPythonPackage rec {
     }; p' weboob/browser/browsers.py weboob/browser/pages.py
   '';
 
+  # Would fail with `Could not find executable: pyuic5`.
+  # That executable will be looked up from an environment variable
+  # in this format when available
+  #
+  # See: https://git.weboob.org/weboob/weboob/blob/1.3/setup.py#L32
+  PYUIC5_EXECUTABLE = "${pyqt5}/bin/pyuic5";
+
   setupPyBuildFlags = ["--qt" "--xdg"];
 
   checkInputs = [ nose ];
