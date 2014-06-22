From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] farstream: Add older farstream 0.1 for telepathy
Date: Sun, 22 Jun 2014 17:46:12 +0000
Message-ID: <3054.patch.4535ffa2b460@nixpkgs.nixlore.dev>
In-Reply-To: <3054@nixpkgs.nixlore.dev>
References: <3054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3054/commits/4535ffa2b460568d2434ac7c213ffb494ca4e6f5
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/farstream/0.1.nix | 26 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  6 +++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/libraries/farstream/0.1.nix

diff --git a/pkgs/development/libraries/farstream/0.1.nix b/pkgs/development/libraries/farstream/0.1.nix
new file mode 100644
index 000000000000..80691225b6e1
--- /dev/null
+++ b/pkgs/development/libraries/farstream/0.1.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, libnice, pkgconfig, python, gstreamer, gst-plugins-base
+, pygobject, gst-python, gupnp_igd
+, gst-plugins-good, gst-plugins-bad, gst-ffmpeg
+}:
+
+stdenv.mkDerivation rec {
+  name = "farstream-0.1.2";
+  src = fetchurl {
+    url = "http://www.freedesktop.org/software/farstream/releases/farstream/${name}.tar.gz";
+    sha256 = "1nbkbvq959f70zhr03fwdibhs0sbf1k7zmbz9w99vda7gdcl0nps";
+  };
+
+  buildInputs = [ libnice python pygobject gupnp_igd libnice ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  propagatedBuildInputs = [ gstreamer gst-plugins-base gst-python
+    gst-plugins-good gst-plugins-bad gst-ffmpeg
+    ];
+
+  meta = {
+    homepage = http://www.freedesktop.org/wiki/Software/Farstream;
+    description = "Audio/Video Communications Framework formely known as farsight";
+    maintainers = [ stdenv.lib.maintainers.urkud ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 96ae70078664..3d5b358f364f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4445,6 +4445,12 @@ let
 
   farsight2 = callPackage ../development/libraries/farsight2 { };
 
+  farstream_0_1 = callPackage ../development/libraries/farstream/0.1.nix {
+    inherit (gst_all_1)
+      gstreamer gst-plugins-base gst-python gst-plugins-good gst-plugins-bad
+      gst-ffmpeg;
+  };
+
   farstream = callPackage ../development/libraries/farstream {
     inherit (gst_all_1)
       gstreamer gst-plugins-base gst-python gst-plugins-good gst-plugins-bad
