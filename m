From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pwntools: init at unstable-2019-10-09
Date: Fri, 11 Oct 2019 16:44:52 +0000
Message-ID: <70982.patch.387b8c3b1d19@nixpkgs.nixlore.dev>
In-Reply-To: <70982@nixpkgs.nixlore.dev>
References: <70982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70982/commits/387b8c3b1d19477a0ee456e51035089809bf4736
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pwntools/2.nix | 36 +++++++++++++++++++
 .../python-modules/pwntools/default.nix       | 34 ++++++++----------
 pkgs/top-level/python-packages.nix            |  5 ++-
 3 files changed, 55 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/development/python-modules/pwntools/2.nix

diff --git a/pkgs/development/python-modules/pwntools/2.nix b/pkgs/development/python-modules/pwntools/2.nix
new file mode 100644
index 000000000000..da7ddbc7dcb7
--- /dev/null
+++ b/pkgs/development/python-modules/pwntools/2.nix
@@ -0,0 +1,36 @@
+{ stdenv, buildPythonPackage, fetchPypi, isPy3k
+, Mako, packaging, pysocks, pygments, ROPGadget
+, capstone, paramiko, pip, psutil
+, pyelftools, pyserial, dateutil
+, requests, tox, unicorn, intervaltree, fetchpatch }:
+
+buildPythonPackage rec {
+  version = "3.12.0";
+  pname = "pwntools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "09a7yhsyqxb4xf2r6mbn3p5zx1wp89lxq7lj34y4zbin6ns5929s";
+  };
+
+  propagatedBuildInputs = [ Mako packaging pysocks pygments ROPGadget capstone paramiko pip psutil pyelftools pyserial dateutil requests tox unicorn intervaltree ];
+
+  disabled = isPy3k;
+  doCheck = false; # no setuptools tests for the package
+
+  # Can be removed when 3.13.0 is released
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/Gallopsled/pwntools/commit/9859f54a21404174dd17efee02f91521a2dd09c5.patch";
+      sha256 = "0p0h87npn1mwsd8ciab7lg74bk3ahlk5r0mjbvx4jhihl2gjc3z2";
+    })
+  ];
+
+
+  meta = with stdenv.lib; {
+    homepage = "http://pwntools.com";
+    description = "CTF framework and exploit development library";
+    license = licenses.mit;
+    maintainers = with maintainers; [ bennofs kristoff3r ];
+  };
+}
diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
index da7ddbc7dcb7..b5a5a767c511 100644
--- a/pkgs/development/python-modules/pwntools/default.nix
+++ b/pkgs/development/python-modules/pwntools/default.nix
@@ -1,36 +1,32 @@
-{ stdenv, buildPythonPackage, fetchPypi, isPy3k
+{ stdenv, buildPythonPackage, fetchFromGitHub
 , Mako, packaging, pysocks, pygments, ROPGadget
 , capstone, paramiko, pip, psutil
 , pyelftools, pyserial, dateutil
-, requests, tox, unicorn, intervaltree, fetchpatch }:
+, requests, sortedcontainers, tox, unicorn
+, intervaltree }:
+
 
 buildPythonPackage rec {
-  version = "3.12.0";
+  version = "unstable-2019-10-09";
   pname = "pwntools";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "09a7yhsyqxb4xf2r6mbn3p5zx1wp89lxq7lj34y4zbin6ns5929s";
+  src = fetchFromGitHub {
+    owner = "Gallopsled";
+    repo = pname;
+    rev = "fb1178418b11c7aabc816331fbc2874231121a25";
+    sha256 = "130qar90i0vl3s1yqahf3m31mlsmbgj1lnqhdmncwyzhjzbp0x33";
   };
 
-  propagatedBuildInputs = [ Mako packaging pysocks pygments ROPGadget capstone paramiko pip psutil pyelftools pyserial dateutil requests tox unicorn intervaltree ];
-
-  disabled = isPy3k;
-  doCheck = false; # no setuptools tests for the package
-
-  # Can be removed when 3.13.0 is released
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/Gallopsled/pwntools/commit/9859f54a21404174dd17efee02f91521a2dd09c5.patch";
-      sha256 = "0p0h87npn1mwsd8ciab7lg74bk3ahlk5r0mjbvx4jhihl2gjc3z2";
-    })
-  ];
+  propagatedBuildInputs = [
+		Mako packaging pysocks pygments ROPGadget capstone paramiko pip psutil pyelftools pyserial dateutil requests sortedcontainers tox unicorn intervaltree
+	];
 
+  doCheck = false; # no unit tests for the package
 
   meta = with stdenv.lib; {
     homepage = "http://pwntools.com";
     description = "CTF framework and exploit development library";
     license = licenses.mit;
-    maintainers = with maintainers; [ bennofs kristoff3r ];
+    maintainers = with maintainers; [ bennofs kristoff3r pamplemousse ];
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 07779c38f879..8563445c0049 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6008,7 +6008,10 @@ in {
 
   packet-python = callPackage ../development/python-modules/packet-python { };
 
-  pwntools = callPackage ../development/python-modules/pwntools { };
+  pwntools = if isPy3k then
+       callPackage ../development/python-modules/pwntools { }
+     else
+       callPackage ../development/python-modules/pwntools/2.nix { };
 
   ROPGadget = callPackage ../development/python-modules/ROPGadget { };
 
