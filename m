From: "Allen Nelson" <anelson@narrativescience.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patch to remove large file test in numpy
Date: Tue, 03 Nov 2015 22:31:56 +0000
Message-ID: <10814.patch.b8c784f061e5@nixpkgs.nixlore.dev>
In-Reply-To: <10814@nixpkgs.nixlore.dev>
References: <10814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10814/commits/b8c784f061e5153f61332ce65c335a42c0ab7702
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numpy-no-large-files.patch | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 ++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/numpy-no-large-files.patch

diff --git a/pkgs/development/python-modules/numpy-no-large-files.patch b/pkgs/development/python-modules/numpy-no-large-files.patch
new file mode 100644
index 000000000000..0eb415606d3e
--- /dev/null
+++ b/pkgs/development/python-modules/numpy-no-large-files.patch
@@ -0,0 +1,35 @@
+--- numpy/lib/tests/test_format.py	2015-08-11 12:03:43.000000000 -0500
++++ numpy/lib/tests/test_format_no_large_files.py	2015-11-03 16:03:30.328084827 -0600
+@@ -810,32 +810,5 @@
+     format.write_array_header_1_0(s, d)
+     assert_raises(ValueError, format.read_array_header_1_0, s)
+ 
+-
+-def test_large_file_support():
+-    from nose import SkipTest
+-    if (sys.platform == 'win32' or sys.platform == 'cygwin'):
+-        raise SkipTest("Unknown if Windows has sparse filesystems")
+-    # try creating a large sparse file
+-    tf_name = os.path.join(tempdir, 'sparse_file')
+-    try:
+-        # seek past end would work too, but linux truncate somewhat
+-        # increases the chances that we have a sparse filesystem and can
+-        # avoid actually writing 5GB
+-        import subprocess as sp
+-        sp.check_call(["truncate", "-s", "5368709120", tf_name])
+-    except:
+-        raise SkipTest("Could not create 5GB large file")
+-    # write a small array to the end
+-    with open(tf_name, "wb") as f:
+-        f.seek(5368709120)
+-        d = np.arange(5)
+-        np.save(f, d)
+-    # read it back
+-    with open(tf_name, "rb") as f:
+-        f.seek(5368709120)
+-        r = np.load(f)
+-    assert_array_equal(r, d)
+-
+-
+ if __name__ == "__main__":
+     run_module_suite()
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f6ad5d2a8974..5550b09645eb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10202,6 +10202,12 @@ let
     buildInputs = [ pkgs.gfortran self.nose ];
     propagatedBuildInputs = [ support.openblas ];
 
+    # This patch removes the test of large file support, which takes forever
+    # and can cause the machine to run out of disk space when run.
+    patchPhase = ''
+      patch -p0 < ${../development/python-modules/numpy-no-large-files.patch}
+    '';
+
     meta = {
       description = "Scientific tools for Python";
       homepage = "http://numpy.scipy.org/";
