From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] pythonPackages.pyscf: 1.6.6 -> 1.7.1
Date: Thu, 30 Jan 2020 16:03:48 +0000
Message-ID: <78872.patch.3d26d6087b7b@nixpkgs.nixlore.dev>
In-Reply-To: <78872@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872/commits/3d26d6087b7b61b96628199bce96236def5a4544
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyscf/default.nix          | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index 13974d2ba074..777a8d0f83f7 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "pyscf";
-  version = "1.6.6";
+  version = "1.7.1";
 
   # must download from GitHub to get the Cmake & C source files
   src = fetchFromGitHub {
     owner = "pyscf";
     repo = pname;
     rev = "v${version}";
-    sha256 = "097cm1823r1v3hv7nk3m2k2xg2z4knsczhahxdgipwgrpank8fab";
+    sha256 = "0fciw9id8fr9396sz52ap5gys0i9hmrmrwm0i1k1k7aciqab3kls";
   };
 
   disabled = isPy27;
@@ -93,8 +93,9 @@ buildPythonPackage rec {
   checkPhase = ''
     runHook preCheck
 
-    nosetests -vv \
+    nosetests -v \
       --where=pyscf \
+      --detailed-errors \
       --exclude-dir=geomopt \
       --exclude-dir=dmrgscf \
       --exclude-dir=fciqmcscf \
@@ -115,11 +116,11 @@ buildPythonPackage rec {
       --exclude=skip \
       --exclude=call_in_background \
       --exclude=libxc_cam_beta_bug \
-      --ignore-files=test_kuccsd_supercell_vs_kpts.py \
-      --ignore-files=test_kccsd_ghf.py \
-      --ignore-files=test_h_.*.py \
-      --ignore-files=test_P_uadc_ip.py \
-      --ignore-files=test_P_uadc_ea.py \
+      --ignore-files=test_kuccsd_supercell_vs_kpts\.py \
+      --ignore-files=test_kccsd_ghf\.py \
+      --ignore-files=test_h_.*\.py \
+      --ignore-files=test_P_uadc_ip\.py \
+      --ignore-files=test_P_uadc_ea\.py \
       --exclude-test=pbc/gw/test/test_kgw_slow_supercell.DiamondTestSupercell3 \
       --exclude-test=pbc/gw/test/test_kgw_slow_supercell.DiamondKSTestSupercell3 \
       --exclude-test=pbc/gw/test/test_kgw_slow.DiamondTestSupercell3 \
@@ -131,7 +132,7 @@ buildPythonPackage rec {
       --exclude-test=pbc/tdscf/test/test_kproxy_supercell_ks.DiamondTestSupercell3 \
       --ignore-files=.*_slow.*py \
       --ignore-files=.*_kproxy_.*py \
-      --ignore-files=test_proxy.py
+      --ignore-files=test_proxy\.py
 
       runHook postCheck
   '';
