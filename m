From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] pyscf: cleanup unused code
Date: Thu, 30 Jan 2020 16:03:41 +0000
Message-ID: <78872.patch.a70627528308@nixpkgs.nixlore.dev>
In-Reply-To: <78872@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872/commits/a70627528308458de4a1d3287b5cedc85460bd30
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyscf/default.nix          | 29 +++----------------
 1 file changed, 4 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index 321ea0c52139..c877b0431ae1 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -46,21 +46,17 @@ buildPythonPackage rec {
     scipy
   ];
 
-  # prePatch = ''
-  #   # echo "recursive-include pyscf test" >> MANIFEST.in
-  #   # substituteInPlace setup.py --replace "*test*" ""  # include tests in output
-  #   # substituteInPlace pyscf/lib/misc.py --replace "_loaderpath = os.path.dirname(__file__)" "_loaderpath = os.path.dirname(__file__); print(_loaderpath)"
-  # '';
-
   PYSCF_INC_DIR = lib.strings.makeLibraryPath [ libcint libxc ];
 
   pythonImportsCheck = [ "pyscf" ];
+
   checkInputs = [ nose nose-exclude ];
   # from source/.travis.yml, mostly
   # Tests take about 50 mins to run
   checkPhase = ''
-    # substituteInPlace pyscf/lib/misc.py --replace "__file__" "param.__file__"
-    cp ./dist/tmpbuild/pyscf/pyscf/lib/*.so ./pyscf/lib/  # HACK: Move compiled libraries to test dir so pyscf import mechanism can find them
+    # HACK: Move compiled libraries to test dir so pyscf import mechanism can find them
+    cp ./dist/tmpbuild/pyscf/pyscf/lib/*.so ./pyscf/lib/
+
     nosetests -vv -x \
       --where=pyscf \
       --no-path \
@@ -101,24 +97,7 @@ buildPythonPackage rec {
       --ignore-files=.*_slow.*py \
       --ignore-files=.*_kproxy_.*py \
       --ignore-files=test_proxy.py
-      # --collect-only
-      # tdscf/*_slow.py gw/*_slow.py are not compatible with python3.[456] and old numpy
-
-      # Unused flags, from testing
-      # --nocapture \
-      # --first-pkg-wins \
-      # --traverse-namespace \
-      # --exclude-dir=examples \
   '';
-  # checkInputs = [ pytest ];
-  # checkPhase = ''
-  #   cd pyscf
-  #   for directory in `find . -type d -mindepth 1 -maxdepth 1 | sort -z`
-  #   do
-  #     echo "Testing $directory"
-  #     ( pytest $directory )
-  #   done
-  # '';
 
   meta = with lib; {
     description = "Python-based Simulations of Chemistry Framework";
