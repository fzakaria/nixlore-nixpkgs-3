From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] transmageddon: New package, as it uses pygobject.
Date: Fri, 01 Mar 2013 22:42:01 +0000
Message-ID: <350.patch.21ef8f2d8b0f@nixpkgs.nixlore.dev>
In-Reply-To: <350@nixpkgs.nixlore.dev>
References: <350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350/commits/21ef8f2d8b0fe775efe025fa41b6c2848e66fb87
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mainly this is added so we have an example to test if pygobject integration
works. Unfortunately the version seems to be for pygi before it has been merged
into pygobject. So we will set all pointers to prepare for this, so that we only
have to change the git revision to some later version in order to get it running
(build is running fine, which doesn't come as a surprise for a project using
Python).

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 .../video/transmageddon/default.nix           | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/video/transmageddon/default.nix

diff --git a/pkgs/applications/video/transmageddon/default.nix b/pkgs/applications/video/transmageddon/default.nix
new file mode 100644
index 000000000000..76f1401afde0
--- /dev/null
+++ b/pkgs/applications/video/transmageddon/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchgit, autoconf, automake, libtool, makeWrapper
+, python, pygobject, intltool }:
+
+stdenv.mkDerivation rec {
+  name = "transmageddon-0.22";
+
+  preConfigure = "autoreconf -vfi";
+
+  src = fetchgit {
+    url = git://git.gnome.org/transmageddon;
+    rev = "8b1eedadae484b3fb6599d27ff4cbe9ec5e3a3b9";
+    sha256 = "97567a3e26e54d10f28374b514fdee5d87776d185b56c6b74c1eb0dae11bc5a8";
+  };
+
+  pythonPath = [ pygobject ];
+
+  postInstall = ''
+    wrapProgram "$out/bin/transmageddon" \
+      --set PYTHONPATH $(toPythonPath "${pygobject}"):$PYTHONPATH
+  '';
+
+  buildInputs = [ autoconf automake libtool makeWrapper intltool python ];
+
+  meta = {
+    homepage = http://www.linuxrising.org;
+    license = stdenv.lib.licenses.lgpl21;
+    description = "A video transcoder using GStreamer";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8932554b7991..9e4d274ac163 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7802,6 +7802,8 @@ let
     wrapPython = pythonPackages.wrapPython;
   };
 
+  transmageddon = callPackage ../applications/video/transmageddon { };
+
   transmission = callPackage ../applications/networking/p2p/transmission { };
 
   transmission_remote_gtk = callPackage ../applications/networking/p2p/transmission-remote-gtk {};
