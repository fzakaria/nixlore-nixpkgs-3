From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbstripout: wrap the executable
Date: Sat, 27 May 2017 11:11:43 +0000
Message-ID: <26151.patch.707dce3c1762@nixpkgs.nixlore.dev>
In-Reply-To: <26151@nixpkgs.nixlore.dev>
References: <26151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26151/commits/707dce3c176229a12e7a563f5ce3dfa660b05128
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without wrapping, installing nbstripout adds Python, Jupyter and some other
run-time dependencies to PATH. With wrapping, they are only visible to
nbstripout.
---
 .../version-management/nbstripout/default.nix | 72 +++++++++++--------
 1 file changed, 42 insertions(+), 30 deletions(-)

diff --git a/pkgs/applications/version-management/nbstripout/default.nix b/pkgs/applications/version-management/nbstripout/default.nix
index c3ed61f31a23..6e296dbd9933 100644
--- a/pkgs/applications/version-management/nbstripout/default.nix
+++ b/pkgs/applications/version-management/nbstripout/default.nix
@@ -1,38 +1,50 @@
-{lib, python2Packages, git, mercurial, coreutils}:
+{lib, python2Packages, git, mercurial, coreutils, runCommand, makeWrapper}:
 
 with python2Packages;
-buildPythonApplication rec {
-  name = "${pname}-${version}";
-  version = "0.3.0";
-  pname = "nbstripout";
+let
+  nbstripout = buildPythonApplication rec {
+    name = "${pname}-${version}";
+    version = "0.3.0";
+    pname = "nbstripout";
 
-  # Mercurial should be added as a build input but because it's a Python
-  # application, it would mess up the Python environment. Thus, don't add it
-  # here, instead add it to PATH when running unit tests
-  buildInputs = [ pytest pytest-flake8 pytest-cram git pytestrunner ];
-  propagatedBuildInputs = [ ipython nbformat ];
+    # Mercurial should be added as a build input but because it's a Python
+    # application, it would mess up the Python environment. Thus, don't add it
+    # here, instead add it to PATH when running unit tests
+    buildInputs = [ pytest pytest-flake8 pytest-cram git pytestrunner ];
+    propagatedBuildInputs = [ nbformat ];
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "126xhjma4a0k7gq58hbqglhb3rai0a576azz7g8gmqjr3kl0264v";
-  };
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "126xhjma4a0k7gq58hbqglhb3rai0a576azz7g8gmqjr3kl0264v";
+    };
 
-  # for some reason, darwin uses /bin/sh echo native instead of echo binary, so
-  # force using the echo binary
-  postPatch = ''
-    substituteInPlace tests/test-git.t --replace "echo" "${coreutils}/bin/echo"
-  '';
+    # for some reason, darwin uses /bin/sh echo native instead of echo binary, so
+    # force using the echo binary
+    postPatch = ''
+      substituteInPlace tests/test-git.t --replace "echo" "${coreutils}/bin/echo"
+    '';
 
-  # ignore flake8 tests for the nix wrapped setup.py
-  checkPhase = ''
-    PATH=$PATH:$out/bin:${mercurial}/bin pytest --ignore=nix_run_setup.py .
-  '';
+    # ignore flake8 tests for the nix wrapped setup.py
+    checkPhase = ''
+      PATH=$PATH:$out/bin:${mercurial}/bin pytest --ignore=nix_run_setup.py .
+    '';
 
-  meta = {
-    inherit version;
-    description = "Strip output from Jupyter and IPython notebooks";
-    homepage = https://github.com/kynan/nbstripout;
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ jluttine ];
+    meta = {
+      inherit version;
+      description = "Strip output from Jupyter and IPython notebooks";
+      homepage = https://github.com/kynan/nbstripout;
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ jluttine ];
+    };
   };
-}
+in
+# Wrap the executable so that only it is added to the path but not the
+# dependencies (python, jupyter, etc).
+runCommand "nbstripout"
+  { buildInputs = [ nbstripout makeWrapper ]; }
+  ''
+    mkdir -p $out/bin
+    makeWrapper \
+      ${nbstripout}/bin/nbstripout \
+      $out/bin/nbstripout
+  ''
