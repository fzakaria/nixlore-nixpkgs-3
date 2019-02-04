From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] pythonModules.werkzeug: Forward-port PyPy fix.
Date: Mon, 04 Feb 2019 09:38:32 +0000
Message-ID: <55182.patch.15b3cfa5f51d@nixpkgs.nixlore.dev>
In-Reply-To: <55182@nixpkgs.nixlore.dev>
References: <55182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55182/commits/15b3cfa5f51da52b6b73c66686cf600d8e4f292e
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Included a comment for the upstream commit where this was fixed
recently:
https://github.com/pallets/werkzeug/commit/1cfdcf9824cb20e362979e8f7734012926492165
---
 pkgs/development/python-modules/werkzeug/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/werkzeug/default.nix b/pkgs/development/python-modules/werkzeug/default.nix
index 9496d51bfc1e..e7e9f51f1807 100644
--- a/pkgs/development/python-modules/werkzeug/default.nix
+++ b/pkgs/development/python-modules/werkzeug/default.nix
@@ -14,6 +14,13 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ itsdangerous ];
   checkInputs = [ pytest requests glibcLocales hypothesis ];
 
+  # Hi! New version of Werkzeug? Please double-check that this commit is
+  # inclucded, and then remove the following patch.
+  # https://github.com/pallets/werkzeug/commit/1cfdcf9824cb20e362979e8f7734012926492165
+  patchPhase = ''
+    substituteInPlace "tests/test_serving.py" --replace "'python'" "sys.executable"
+  '';
+
   checkPhase = ''
     LC_ALL="en_US.UTF-8" py.test ${stdenv.lib.optionalString stdenv.isDarwin "-k 'not test_get_machine_id'"}
   '';
