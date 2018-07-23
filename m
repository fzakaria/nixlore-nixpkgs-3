From: "Andre Ryser" <andre.ryser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] revelation: init at 0.4.14
Date: Mon, 23 Jul 2018 18:46:52 +0000
Message-ID: <44022.patch.f2c16e3ff9f7@nixpkgs.nixlore.dev>
In-Reply-To: <44022@nixpkgs.nixlore.dev>
References: <44022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44022/commits/f2c16e3ff9f78db614f67e7d2ccc4e5d7bbc54d2
X-GitHub-Login: trizinix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/revelation/default.nix |  40 ++++++
 .../misc/revelation/remove-randpool.patch     | 133 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   6 +-
 3 files changed, 177 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/misc/revelation/default.nix
 create mode 100644 pkgs/applications/misc/revelation/remove-randpool.patch

diff --git a/pkgs/applications/misc/revelation/default.nix b/pkgs/applications/misc/revelation/default.nix
new file mode 100644
index 000000000000..699bcc019b86
--- /dev/null
+++ b/pkgs/applications/misc/revelation/default.nix
@@ -0,0 +1,40 @@
+{ stdenv, fetchurl, pkgconfig, python2Packages, gnome2, intltool }:
+
+stdenv.mkDerivation rec {
+  name = "revelation-${version}";
+  version = "0.4.14";
+
+  src = fetchurl {
+    url = "https://bitbucket.org/erikg/revelation/downloads/${name}.tar.bz2";
+    sha256 = "2ab3d1d8bcc2f441feb58122ee6a0fe4070412228194843a180a7b1c9e910019";
+  };
+
+  patches = [ ./remove-randpool.patch ];
+
+  buildInputs = [ gnome2.GConf intltool ];
+
+  nativeBuildInputs = [
+    python2Packages.wrapPython
+    pkgconfig
+  ];
+
+  propagatedBuildInputs = with python2Packages; [
+    pygtk pygobject2 pycrypto dbus-python gnome2.gnome_python python2Packages.cracklib
+  ];
+
+  preBuild = ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE $(pkg-config --cflags gtk+-2.0) $(pkg-config --cflags pygtk-2.0)"
+  '';
+
+  postFixup = ''
+    wrapPythonPrograms
+  '';
+
+  meta = {
+    description = "A password manager for the GNOME desktop";
+    homepage = https://revelation.olasagasti.info/;
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = with stdenv.lib.maintainers; [ trizinix ];
+    platforms = with stdenv.lib.platforms; linux;
+  };
+}
diff --git a/pkgs/applications/misc/revelation/remove-randpool.patch b/pkgs/applications/misc/revelation/remove-randpool.patch
new file mode 100644
index 000000000000..fed77e05bf9e
--- /dev/null
+++ b/pkgs/applications/misc/revelation/remove-randpool.patch
@@ -0,0 +1,133 @@
+diff --git a/src/bundle/AfSplitter.py b/src/bundle/AfSplitter.py
+index e82c21b..007fd2a 100644
+--- a/src/bundle/AfSplitter.py
++++ b/src/bundle/AfSplitter.py
+@@ -42,14 +42,14 @@ import hashlib, string, math, struct
+ 
+ # will need changed to use Crypto.Random (now in python-crypt git)
+ # see: http://lists.dlitz.net/pipermail/pycrypto/2008q3/000020.html
+-from Crypto.Util.randpool import RandomPool
+-from Crypto.Cipher import XOR
++import Crypto.Random
++import Crypto.Util.strxor
++
+ 
+ def _xor(a, b):
+ 	"""Internal function to performs XOR on two strings a and b"""
+ 
+-	xor = XOR.new(a)
+-	return xor.encrypt(b)
++        return Crypto.Util.strxor.strxor(a, b)
+ 
+ def _diffuse(block, size, digest):
+ 	"""Internal function to diffuse information inside a buffer"""
+@@ -81,24 +81,19 @@ def AFSplit(data, stripes, digesttype='sha1'):
+ 
+ 	blockSize = len(data)
+ 
+-	rand = RandomPool()
+-
+ 	bufblock = "\x00" * blockSize
+ 
+ 	ret = ""
+ 	for i in range(0, stripes-1):
+ 
+ 		# Get some random data
+-		rand.randomize()
+-		rand.stir()
+-		r = rand.get_bytes(blockSize)
++		r = Crypto.Random.get_random_bytes(blockSize)
+ 		if rand.entropy < 0:
+ 			print "Warning: RandomPool entropy dropped below 0"
+ 
+ 		ret += r
+ 		bufblock = _xor(r, bufblock)
+ 		bufblock = _diffuse(bufblock, blockSize, digesttype)
+-		rand.add_event(bufblock)
+ 
+ 	ret += _xor(bufblock, data)
+ 	return ret
+diff --git a/src/bundle/PBKDFv2.py b/src/bundle/PBKDFv2.py
+index 8a79a6f..5b9fd0aa 100644
+--- a/src/bundle/PBKDFv2.py
++++ b/src/bundle/PBKDFv2.py
+@@ -32,7 +32,7 @@ http://www.gnu.org/copyleft/gpl.html
+ """
+ 
+ import struct, string, math, hashlib, hmac # RFC2104
+-from Crypto.Cipher import XOR
++import Crypto.Util.strxor
+ 
+ ################ PBKDFv2
+ class PBKDFv2:
+@@ -145,5 +145,4 @@ class PBKDFv2:
+         if len(a) != len(b):
+             raise ValueError("ERROR: Strings are of different size! %s %s" % (len(a), len(b)))
+ 
+-	xor = XOR.new(a)
+-	return xor.encrypt(b)
++        return Crypto.Util.strxor.strxor(a, b)
+diff --git a/src/bundle/luks.py b/src/bundle/luks.py
+index 073977b..d5aa9c3 100644
+--- a/src/bundle/luks.py
++++ b/src/bundle/luks.py
+@@ -65,7 +65,7 @@ import os, math, struct, stat, hashlib
+ 
+ # will need changed to use Crypto.Random (now in python-crypt git)
+ # see: http://lists.dlitz.net/pipermail/pycrypto/2008q3/000020.html
+-from Crypto.Util.randpool import RandomPool
++import Crypto.Random
+ from Crypto.Cipher import *
+ import PBKDFv2, AfSplitter
+ 
+@@ -178,13 +178,11 @@ class LuksFile:
+ 		self.keyBytes = masterSize
+ 		self.hashSpec = hashSpec
+ 
+-		rand = RandomPool(self.SALT_SIZE + 16 + masterSize)
+-
+ 		# Generate the salt
+-		self.mkDigestSalt = rand.get_bytes(self.SALT_SIZE)
++                self.mkDigestSalt = Crypto.Random.get_random_bytes(self.SALT_SIZE)
+ 
+ 		# Generate a random master key
+-		self.masterKey = rand.get_bytes(self.keyBytes)
++		self.masterKey = Crypto.Random.get_random_bytes(self.keyBytes)
+ 		self.ivGen.set_key(self.masterKey)
+ 
+ 		# generate the master key digest
+@@ -210,7 +208,7 @@ class LuksFile:
+ 		self.payloadOffset = currentSector
+ 
+ 		# Generate a UUID for this file
+-		self._uuidgen(rand)
++		self._uuidgen()
+ 
+ 		# Create a new file, and save the header into it
+ 		self.file = file
+@@ -263,8 +261,7 @@ class LuksFile:
+ 		key.passwordIterations = iterations
+ 
+ 		# Generate a random salt for this key
+-		rand = RandomPool(self.SALT_SIZE)
+-		key.passwordSalt = rand.get_bytes(self.SALT_SIZE)
++		key.passwordSalt = Crypto.Random.get_random_bytes(self.SALT_SIZE)
+ 
+ 		# Hash the key using PBKDFv2
+ 		pbkdf = PBKDFv2.PBKDFv2()
+@@ -594,13 +591,13 @@ class LuksFile:
+ 		self.cipherName = cipherName
+ 		self.cipherMode = cipherMode
+ 
+-	def _uuidgen(self, rand):
++	def _uuidgen(self):
+ 		"""Internal function to generate a UUID"""
+ 
+ 		# I copied this code (and slightly modified it) from a module written
+ 		# by Denys Duchier http://ofxsuite.berlios.de/uuid.py  (which is under the GPL)
+ 
+-		buf = rand.get_bytes(16)
++		buf = Crypto.Random.get_random_bytes(16)
+ 		low,mid,hi_and_version,seq,node = struct.unpack(">IHHH6s",buf)
+ 		seq = (seq & 0x3FFF) | 0x8000
+ 		hi_and_version = (hi_and_version & 0x0FFF) | 0x4000
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0264374a94d..f93f277426af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11842,7 +11842,7 @@ with pkgs;
   sofia_sip = callPackage ../development/libraries/sofia-sip { };
 
   soil = callPackage ../development/libraries/soil { };
-  
+
   sonic = callPackage ../development/libraries/sonic { };
 
   soprano = callPackage ../development/libraries/soprano { };
@@ -18056,6 +18056,8 @@ with pkgs;
   retroshare = libsForQt5.callPackage ../applications/networking/p2p/retroshare { };
   retroshare06 = retroshare;
 
+  revelation = callPackage ../applications/misc/revelation { };
+
   ricochet = libsForQt5.callPackage ../applications/networking/instant-messengers/ricochet { };
 
   ries = callPackage ../applications/science/math/ries { };
@@ -20922,7 +20924,7 @@ with pkgs;
   spyder = pythonPackages.spyder;
 
   openspace = callPackage ../applications/science/astronomy/openspace { };
-  
+
   stellarium = libsForQt5.callPackage ../applications/science/astronomy/stellarium { };
 
   tulip = callPackage ../applications/science/misc/tulip {
