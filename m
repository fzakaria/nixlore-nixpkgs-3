From: "Allen Nelson" <ithinkican@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Modified test script to use $TMPDIR
Date: Tue, 26 May 2015 00:42:52 +0000
Message-ID: <7996.patch.3013a3be2f43@nixpkgs.nixlore.dev>
In-Reply-To: <7996@nixpkgs.nixlore.dev>
References: <7996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7996/commits/3013a3be2f438fca233c8fafcde72def16083b58
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e239e62a66a..d55e94eff5fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7824,22 +7824,20 @@ let
       runHook preCheck
 
       _python=${python}/bin/${python.executable}
-      test_dir=$(mktemp -d /tmp/numpy-test-XXX)
-      install_root=$(mktemp -d /tmp/numpy-test-install-XXX)
-      install_dir="$install_root/lib/${python.libPrefix}/site-packages"
+      install_dir="$TMPDIR/test_install/lib/${python.libPrefix}/site-packages"
       mkdir -p $install_dir
       export PYTHONPATH="$install_dir:$PYTHONPATH"
 
       $_python setup.py install \
         --install-lib=$install_dir \
         --old-and-unmanageable \
-        --prefix="$install_root"
+        --prefix="$TMPDIR/test_install"
 
-      pushd $test_dir
+      mkdir $TMPDIR/run_tests
+      pushd $TMPDIR/run_tests
       $_python -c 'import numpy; numpy.test("full", verbose=10)'
       popd
-      rm -r $test_dir
-      rm -r $install_dir
+
       runHook postCheck
   '';
 
