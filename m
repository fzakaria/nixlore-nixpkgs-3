From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/88] python/pyudev: 0.16.1 -> 0.21.0
Date: Sun, 25 Dec 2016 06:10:17 +0000
Message-ID: <21403.patch.d99ceaeb9eb6@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/d99ceaeb9eb649bccce6fe21037fd7c0c2fc006f
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changes are a bit longer, see:

https://github.com/pyudev/pyudev/blob/v0.21.0/CHANGES.rst

While doCheck is implicitly true, the tests aren't actually hooked into
setup.py but need to be run via py.test.

I'm not running them on purpose because pyudev's tests assume they're on
a full-featured (GNU/)Linux system and thus the majority of the tests
fail.

Tested against Python 2.7, 3.4, 3.5 and 3.6.

Note that Python 3.3 doesn't work because the package requires the enum
module, which is only available since Python 3.4 so I've disabled
support for Python 3.3 for pyudev.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c1b20380049e..2870f415a7a1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21072,20 +21072,29 @@ in {
 
   pyudev = buildPythonPackage rec {
     name = "pyudev-${version}";
-    version = "0.16.1";
+    version = "0.21.0";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/p/pyudev/${name}.tar.gz";
-      sha256 = "765d1c14bd9bd031f64e2612225621984cb2bbb8cbc0c03538bcc4c735ff1c95";
+      sha256 = "0arz0dqp75sszsmgm6vhg92n1lsx91ihddx3m944f4ah0487ljq9";
     };
 
+    disabled = isPy33;
+
     postPatch = ''
-      sed -i -e '/udev_library_name/,/^ *libudev/ {
-        s|CDLL([^,]*|CDLL("${pkgs.systemd.lib}/lib/libudev.so.1"|p; d
-      }' pyudev/_libudev.py
+      sed -i -e '/library_name *= */d' -e 's/library_name/name/g' \
+        src/pyudev/_ctypeslib/utils.py
+
+      sed -i -e '/load_ctypes_library/ {
+        s,"libc","${stdenv.glibc.out}/lib/libc.so.6",g
+        s,'\'''udev'\''',"${pkgs.systemd.lib}/lib/libudev.so",g
+      }' src/pyudev/_os/pipe.py src/pyudev/core.py
     '';
 
-    propagatedBuildInputs = with self; [ pkgs.systemd ];
+    # Note that tests aren't actually run, because there is no setup.py hook.
+    # This is fine because the tests would fail in the builder sandbox anyway.
+    checkInputs = with self; [ pytest mock docutils hypothesis ];
+    propagatedBuildInputs = [ self.six pkgs.systemd ];
 
     meta = {
       homepage = "http://pyudev.readthedocs.org/";
