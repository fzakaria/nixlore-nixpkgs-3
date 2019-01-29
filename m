From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulseaudio-dlna: downgrade dep zeroconf to 0.19.1
Date: Tue, 29 Jan 2019 12:32:18 +0000
Message-ID: <54880.patch.bf62712a0da0@nixpkgs.nixlore.dev>
In-Reply-To: <54880@nixpkgs.nixlore.dev>
References: <54880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54880/commits/bf62712a0da05457a414142d0870b39fab09b8c5
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Python package zeroconf dropped support for Python 2 starting from
version 0.20.0, so we need to use the previous version, 0.19.1, for
pulseaudio-dlna.

0.19.1.nix was taken from 8655259bfe22b97686598345377062601480e615

See: https://github.com/jstasiak/python-zeroconf#0200
---
 .../audio/pulseaudio-dlna/default.nix         |  2 +-
 .../python-modules/zeroconf/0.19.1.nix        | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 25 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/zeroconf/0.19.1.nix

diff --git a/pkgs/applications/audio/pulseaudio-dlna/default.nix b/pkgs/applications/audio/pulseaudio-dlna/default.nix
index 72af8aff106b..88ed5a1eac10 100644
--- a/pkgs/applications/audio/pulseaudio-dlna/default.nix
+++ b/pkgs/applications/audio/pulseaudio-dlna/default.nix
@@ -30,7 +30,7 @@ pythonPackages.buildPythonApplication rec {
 
   propagatedBuildInputs = with pythonPackages; [
     dbus-python docopt requests setproctitle protobuf psutil futures
-    chardet notify2 netifaces pyroute2 pygobject2 lxml zeroconf ]
+    chardet notify2 netifaces pyroute2 pygobject2 lxml zeroconf_19 ]
     ++ stdenv.lib.optional mp3Support lame
     ++ stdenv.lib.optional opusSupport opusTools
     ++ stdenv.lib.optional faacSupport faac
diff --git a/pkgs/development/python-modules/zeroconf/0.19.1.nix b/pkgs/development/python-modules/zeroconf/0.19.1.nix
new file mode 100644
index 000000000000..5502a8236dae
--- /dev/null
+++ b/pkgs/development/python-modules/zeroconf/0.19.1.nix
@@ -0,0 +1,22 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, netifaces, six, enum-compat }:
+
+buildPythonPackage rec {
+  pname = "zeroconf";
+  version = "0.19.1";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0ykzg730n915qbrq9bn5pn06bv6rb5zawal4sqjyfnjjm66snkj3";
+  };
+
+  propagatedBuildInputs = [ netifaces six enum-compat ];
+
+  meta = with stdenv.lib; {
+    description = "A pure python implementation of multicast DNS service discovery";
+    homepage = https://github.com/jstasiak/python-zeroconf;
+    license = licenses.lgpl21;
+    maintainers = with maintainers; [ abbradar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1e5a3c65a284..4205c240f104 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5039,6 +5039,8 @@ in {
   zeitgeist = disabledIf isPy3k
     (toPythonModule (pkgs.zeitgeist.override{python2Packages=self;})).py;
 
+  zeroconf_19 = callPackage ../development/python-modules/zeroconf/0.19.1.nix { };
+
   zeroconf = callPackage ../development/python-modules/zeroconf { };
 
   zipfile36 = callPackage ../development/python-modules/zipfile36 { };
