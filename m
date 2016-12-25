From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/88] python/pocketlint: init at 0.13
Date: Sun, 25 Dec 2016 06:10:02 +0000
Message-ID: <21403.patch.76ee7db7db38@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/76ee7db7db38f30e7e0da3762c33e842edecb08a
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a package that is required for running common tests against
projects from RedHat/Fedora, for example libbytesize.

I'm removing nix_run_setup.py before the check phase because that files
triggers a few pylint warnings and in turn causes the tests to fail.

Note that I don't use rm -f here to make sure the build fails once we no
longer need the nix_run_setup.py file so we can remove the reference
from the pocketlint as well.

Tested by building against Python 3.3, 3.4, 3.5 and 3.6.

Building against Python 3.6 has failed because of a test failure in
pylint, so it's only a transient failure.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/top-level/python-packages.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa94c114371b..c1b20380049e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18979,6 +18979,39 @@ in {
     };
   };
 
+  pocketlint = buildPythonPackage rec {
+    name = "pocketlint-${version}";
+    version = "0.13";
+
+    src = pkgs.fetchFromGitHub {
+      owner = "rhinstaller";
+      repo = "pocketlint";
+      rev = version;
+      sha256 = "1jymkd62n7dn533wczyw8xpxfmhj79ss340hgk1ny90xj2jaxs2f";
+    };
+
+    # Python 2.x and PyPy are not supported.
+    disabled = !isPy3k;
+
+    propagatedBuildInputs = [ self.polib self.six ];
+
+    postPatch = ''
+      sed -i -r \
+        -e 's,"(/usr/bin/)?python3-pylint","${self.pylint}/bin/pylint",' \
+        pocketlint/__init__.py
+    '';
+
+    checkPhase = ''
+      rm nix_run_setup.py
+      ${python.interpreter} tests/pylint/runpylint.py
+    '';
+
+    meta = {
+      description = "Shared code for running pylint against RedHat projects";
+      homepage = "https://github.com/rhinstaller/pocketlint";
+      license = licenses.gpl2Plus;
+    };
+  };
 
   polib = buildPythonPackage rec {
     name = "polib-${version}";
