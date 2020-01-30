From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] pyscf: tests running
Date: Thu, 30 Jan 2020 16:03:40 +0000
Message-ID: <78872.patch.29126f8ebe80@nixpkgs.nixlore.dev>
In-Reply-To: <78872@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872/commits/29126f8ebe80753bb1234920d7d10259de652c64
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyscf/default.nix          | 74 ++++++++++++++++++-
 1 file changed, 71 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index 36465dfb9bbf..321ea0c52139 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -8,7 +8,9 @@
 , h5py
 , numpy
 , scipy
-, pytest
+  # Check Inputs
+, nose
+, nose-exclude
 }:
 
 buildPythonPackage rec {
@@ -44,13 +46,79 @@ buildPythonPackage rec {
     scipy
   ];
 
+  # prePatch = ''
+  #   # echo "recursive-include pyscf test" >> MANIFEST.in
+  #   # substituteInPlace setup.py --replace "*test*" ""  # include tests in output
+  #   # substituteInPlace pyscf/lib/misc.py --replace "_loaderpath = os.path.dirname(__file__)" "_loaderpath = os.path.dirname(__file__); print(_loaderpath)"
+  # '';
+
   PYSCF_INC_DIR = lib.strings.makeLibraryPath [ libcint libxc ];
 
   pythonImportsCheck = [ "pyscf" ];
-  checkInputs = [ pytest ];
+  checkInputs = [ nose nose-exclude ];
+  # from source/.travis.yml, mostly
+  # Tests take about 50 mins to run
   checkPhase = ''
-    pytest ./pyscf/tools/test
+    # substituteInPlace pyscf/lib/misc.py --replace "__file__" "param.__file__"
+    cp ./dist/tmpbuild/pyscf/pyscf/lib/*.so ./pyscf/lib/  # HACK: Move compiled libraries to test dir so pyscf import mechanism can find them
+    nosetests -vv -x \
+      --where=pyscf \
+      --no-path \
+      --exclude-dir=geomopt \
+      --exclude-dir=dmrgscf \
+      --exclude-dir=fciqmcscf \
+      --exclude-dir=icmpspt \
+      --exclude-dir=shciscf \
+      --exclude-dir=nao \
+      --exclude-dir=cornell_shci \
+      --exclude-dir=xianci \
+      --exclude=test_bz \
+      --exclude=h2o_vdz \
+      --exclude=test_mc2step_4o4e \
+      --exclude=test_ks_noimport \
+      --exclude=test_jk_single_kpt \
+      --exclude=test_jk_hermi0 \
+      --exclude=test_j_kpts \
+      --exclude=test_k_kpts \
+      --exclude=high_cost \
+      --exclude=skip \
+      --exclude=call_in_background \
+      --exclude=libxc_cam_beta_bug \
+      --ignore-files=test_kuccsd_supercell_vs_kpts.py \
+      --ignore-files=test_kccsd_ghf.py \
+      --ignore-files=test_h_.*.py \
+      --ignore-files=test_P_uadc_ip.py \
+      --ignore-files=test_P_uadc_ea.py \
+      --exclude-test=pbc/gw/test/test_kgw_slow_supercell.DiamondTestSupercell3 \
+      --exclude-test=pbc/gw/test/test_kgw_slow_supercell.DiamondKSTestSupercell3 \
+      --exclude-test=pbc/gw/test/test_kgw_slow.DiamondTestSupercell3 \
+      --exclude-test=pbc/gw/test/test_kgw_slow.DiamondKSTestSupercell3 \
+      --exclude-test=pbc/tdscf/test/test_krhf_slow_supercell.DiamondTestSupercell3 \
+      --exclude-test=pbc/tdscf/test/test_kproxy_hf.DiamondTestSupercell3 \
+      --exclude-test=pbc/tdscf/test/test_kproxy_ks.DiamondTestSupercell3 \
+      --exclude-test=pbc/tdscf/test/test_kproxy_supercell_hf.DiamondTestSupercell3 \
+      --exclude-test=pbc/tdscf/test/test_kproxy_supercell_ks.DiamondTestSupercell3 \
+      --ignore-files=.*_slow.*py \
+      --ignore-files=.*_kproxy_.*py \
+      --ignore-files=test_proxy.py
+      # --collect-only
+      # tdscf/*_slow.py gw/*_slow.py are not compatible with python3.[456] and old numpy
+
+      # Unused flags, from testing
+      # --nocapture \
+      # --first-pkg-wins \
+      # --traverse-namespace \
+      # --exclude-dir=examples \
   '';
+  # checkInputs = [ pytest ];
+  # checkPhase = ''
+  #   cd pyscf
+  #   for directory in `find . -type d -mindepth 1 -maxdepth 1 | sort -z`
+  #   do
+  #     echo "Testing $directory"
+  #     ( pytest $directory )
+  #   done
+  # '';
 
   meta = with lib; {
     description = "Python-based Simulations of Chemistry Framework";
