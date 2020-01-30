From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] pyscf: break check into multiple hooks
Date: Thu, 30 Jan 2020 16:03:42 +0000
Message-ID: <78872.patch.3bc5a81e4410@nixpkgs.nixlore.dev>
In-Reply-To: <78872@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872/commits/3bc5a81e441098ed959e398fabbecd5aac10695a
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pyscf/default.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index c877b0431ae1..74cd825275da 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -52,12 +52,20 @@ buildPythonPackage rec {
 
   checkInputs = [ nose nose-exclude ];
   # from source/.travis.yml, mostly
-  # Tests take about 50 mins to run
-  checkPhase = ''
+  # Tests take about 30 mins to run
+  preCheck = ''
     # HACK: Move compiled libraries to test dir so pyscf import mechanism can find them
     cp ./dist/tmpbuild/pyscf/pyscf/lib/*.so ./pyscf/lib/
 
-    nosetests -vv -x \
+    # Set config used by tests to ensure reproducibility
+    echo 'pbc_tools_pbc_fft_engine = "NUMPY"' > pyscf/pyscf_config.py
+    export OMP_NUM_THREADS=1
+    export PYSCF_CONFIG_FILE=$(pwd)/pyscf/pyscf_config.py
+  '';
+  checkPhase = ''
+    runHook preCheck
+
+    nosetests \
       --where=pyscf \
       --no-path \
       --exclude-dir=geomopt \
@@ -97,6 +105,8 @@ buildPythonPackage rec {
       --ignore-files=.*_slow.*py \
       --ignore-files=.*_kproxy_.*py \
       --ignore-files=test_proxy.py
+
+      runHook postCheck
   '';
 
   meta = with lib; {
